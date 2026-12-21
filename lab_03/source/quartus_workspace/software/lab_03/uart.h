#include <stdio.h>
#include <stdbool.h>
#include <stdint.h>
#include <system.h>
#include <sys/alt_timestamp.h>
#include <altera_avalon_pio_regs.h>
#include "uart.h"

volatile uint32_t* UART;

#define RXDATA		        0
#define TXDATA		        1
#define STATUS		        2
#define CONTROL		        3
#define DIVISOR		        4

#define PE			          (0x1 << 0)
#define FE			          (0x1 << 1)
#define BRK			          (0x1 << 2)
#define ROE			          (0x1 << 3)
#define TOE			          (0x1 << 4)
#define TMT			          (0x1 << 5)
#define TRDY		          (0x1 << 6)
#define RRDY		          (0x1 << 7)
#define E			            (0x1 << 8)

#define CPU_CLOCK	50000000u

typedef struct {
  uint32_t rxdata;
  uint32_t status;
  uint32_t control;
  uint32_t divisor; 
} uart_state_t; 

void uart_snapshot(uart_state_t *p);
void uart_print_debug(uart_state_t *p);
void uart_init(unsigned int baud, bool disable_polling);
void uart_putc(char c);
void uart_puts(char *s);
char uart_getc();
