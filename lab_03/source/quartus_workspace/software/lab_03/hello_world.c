#include <stdio.h>
#include <stdint.h>
#include <system.h>
#include <sys/alt_timestamp.h>
#include <altera_avalon_pio_regs.h>

volatile uint32_t* UART = (uint32_t *) UART_0_BASE;

#define RXDATA		0
#define TXDATA		1
#define STATUS		2
#define CONTROL		3
#define DIVISOR		4

#define PE			(0x1 << 0)
#define FE			(0x1 << 1)
#define BRK			(0x1 << 2)
#define ROE			(0x1 << 3)
#define TOE			(0x1 << 4)
#define TMT			(0x1 << 5)
#define TRDY		(0x1 << 6)
#define RRDY		(0x1 << 7)
#define E			(0x1 << 8)

#define CPU_CLOCK	50000000u

uint32_t uart_reg(unsigned int offset)
{
	return (uint32_t) UART[offset];
}

void uart_print_debug()
{
	printf("RXDATA: %x == 0\nSTATUS: %x\nCONTROL: %x\nDIVISOR: %x\n",
			uart_reg(RXDATA), uart_reg(STATUS), uart_reg(CONTROL), uart_reg(DIVISOR));
}

void uart_init(unsigned int baud) {
	UART[CONTROL] &= ~0xff;

	unsigned int div = (uint32_t) CPU_CLOCK / baud - 1u;
	printf("Divisor set to %x - %d\n", div, div);
	UART[DIVISOR] = div;
}

void uart_putc(char c) {
	while(!(uart_reg(STATUS) & TRDY));

	UART[TXDATA] = (unsigned char) c;
}

void uart_puts(char *s) {
	for (; *s; s++) uart_putc(*s);
}

char uart_getc() {
	while(!(uart_reg(STATUS) & RRDY));

	return UART[RXDATA];
}
void prj1()
{
	uart_print_debug();

	return;
}

void prj2()
{
	uart_init(2400);
	uart_print_debug();

	uart_init(115200);
	uart_print_debug();

	return;
}

void prj3()
{
	uart_init(2400);

	UART[STATUS] = 0;
	uart_print_debug();
	IOWR_ALTERA_AVALON_PIO_DATA(NIOS_HEADER_CONN_BASE, 1);
	IOWR_ALTERA_AVALON_PIO_DATA(NIOS_HEADER_CONN_BASE, 0);
	while(!(uart_reg(STATUS) & TRDY));
	UART[TXDATA] = (unsigned char) 'b';
	UART[TXDATA] = (unsigned char) 'x';
	UART[TXDATA] = (unsigned char) 'a';
	IOWR_ALTERA_AVALON_PIO_DATA(NIOS_HEADER_CONN_BASE, 1);
	IOWR_ALTERA_AVALON_PIO_DATA(NIOS_HEADER_CONN_BASE, 0);
	uart_print_debug();
}

void prj4() {
	uart_init(2400);

	int i;
	char s[2000] = "My name is Peppo";
	for (i = 16; i < 1997; i++) s[i] = 'o';
	s[i++] = 'n';
	s[i++] = 'e';
	s[i++] = '\0';
	IOWR_ALTERA_AVALON_PIO_DATA(NIOS_HEADER_CONN_BASE, 0);
	uart_puts(s);
	IOWR_ALTERA_AVALON_PIO_DATA(NIOS_HEADER_CONN_BASE, 1);
}

void prj5() {
	uart_init(2400);

	while (1) {
		printf("%c\n", uart_getc());
	}
}

int main()
{
//	prj1();
//	prj2();
//	prj3();
	prj4();
//	prj5();
}
