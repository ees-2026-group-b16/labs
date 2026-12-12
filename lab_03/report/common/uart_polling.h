#ifndef LAB03_UART_POLLING_H
#define LAB03_UART_POLLING_H

#include <stdint.h>
#include "io.h"
#include "system.h"

enum { RXDATA = 0, TXDATA, STATUS, CONTROL, DIVISOR };
enum { TMT = 0x20, TRDY = 0x40, RRDY = 0x80 };

static inline void uart_wait(void)
{
    const uint32_t idle = TMT | TRDY;
    while ((IORD(UART_0_BASE, STATUS) & idle) != idle) {}
}

/* divisor is the calculated 16-bit value for the selected rate. */
static inline void uart_init(uint16_t divisor)
{
    IOWR(UART_0_BASE, CONTROL, 0u);
    uart_wait();
    IOWR(UART_0_BASE, STATUS, 0u);
    IOWR(UART_0_BASE, DIVISOR, divisor);
}

static inline void uart_putc(uint8_t byte)
{
    while ((IORD(UART_0_BASE, STATUS) & TRDY) == 0u) {}
    IOWR(UART_0_BASE, TXDATA, byte);
}

static inline uint8_t uart_getc(void)
{
    while ((IORD(UART_0_BASE, STATUS) & RRDY) == 0u) {}
    return (uint8_t)(IORD(UART_0_BASE, RXDATA) & 0xFFu);
}

static inline void uart_puts(const char *text)
{
    for (; *text != '\0'; ++text) {
        uart_putc((uint8_t)*text);
    }
}

#endif
