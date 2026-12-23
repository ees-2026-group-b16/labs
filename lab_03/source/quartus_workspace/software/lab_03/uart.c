#include "uart.h"

volatile uint32_t *UART = (uint32_t *) UART_0_BASE;

void uart_snapshot(uart_state_t *p) {
  p->divisor = UART[DIVISOR];
  p->status  = UART[STATUS];
  p->control = UART[CONTROL];
  p->rxdata  = UART[RXDATA];
}

void uart_print_debug(uart_state_t *p) {
  if (p != NULL)
    printf("RXDATA: %x == 0\nSTATUS: %x\nCONTROL: %x\nDIVISOR: %x\n",
           p->rxdata, p->status, p->control, p->divisor);
  else
    printf("RXDATA: %x == 0\nSTATUS: %x\nCONTROL: %x\nDIVISOR: %x\n",
           UART[RXDATA], UART[STATUS], UART[CONTROL], UART[DIVISOR]);
}

void uart_init(unsigned int baud, bool disable_interrupts) {
  if (disable_interrupts)
    UART[CONTROL] &= ~0x15FF; // disabling ieop (12), idcts (10), ie (8), irrdy (7), itrdy (6), itmt (5), itoe (4), iroe (3), ibrk (2), ife (1), ipe (0)

  unsigned int div = (uint32_t) CPU_CLOCK / baud - 1u;
  printf("Divisor set to %x - %d\n", div, div);
  UART[DIVISOR] = div;
}

void uart_putc(char c) {
  while (!(UART[STATUS] & TRDY));

  UART[TXDATA] = (unsigned char) c;
}

void uart_puts(char *s) {
  for (; *s; s++)
    uart_putc(*s);
}

char uart_getc() {
  while (!(UART[STATUS] & RRDY));

  return UART[RXDATA];
}
