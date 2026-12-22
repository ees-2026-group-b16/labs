#include "uart.h"

#define ACTIVE_PROJECT    1 

void prj1()
{
	uart_print_debug(NULL);
}

void prj2()
{
	uart_init(2400, false);
	uart_print_debug(NULL);

	uart_init(115200, false);
	uart_print_debug(NULL);
}

void prj3_1()
{
	uart_init(2400, false);

	uart_print_debug(NULL);

	IOWR_ALTERA_AVALON_PIO_DATA(NIOS_HEADER_CONN_BASE, 0); // GPIO1(0)
	IOWR_ALTERA_AVALON_PIO_DATA(NIOS_HEADER_CONN_BASE, 1);
	UART[TXDATA] = (unsigned char) 'b';
	IOWR_ALTERA_AVALON_PIO_DATA(NIOS_HEADER_CONN_BASE, 0);

	uart_print_debug(NULL);
}

void prj3_2()
{
	uart_init(2400, false);
  uart_state_t inbetween;

	uart_print_debug(NULL);

	UART[TXDATA] = (unsigned char) 'b';
  uart_snapshot(&inbetween);
	UART[TXDATA] = (unsigned char) 'x';

  uart_print_debug(&inbetween);
	uart_print_debug(NULL);
}

void prj3_3()
{
	uart_init(2400, false);

	uart_print_debug(NULL);

	UART[TXDATA] = (unsigned char) 'b';
	UART[TXDATA] = (unsigned char) 'x';
	UART[TXDATA] = (unsigned char) 'a';
	UART[TXDATA] = (unsigned char) 'f';

	uart_print_debug(NULL);
}

void prj4() {
	uart_init(2400, false);

	int i;
	char s[] = "My name is Peppe";
	// for (i = 16; i < 1997; i++) s[i] = 'o';
	// s[i++] = 'n';
	// s[i++] = 'e';
	// s[i++] = '\0';
	IOWR_ALTERA_AVALON_PIO_DATA(NIOS_HEADER_CONN_BASE, 0);
	IOWR_ALTERA_AVALON_PIO_DATA(NIOS_HEADER_CONN_BASE, 1);
	uart_puts(s);
	IOWR_ALTERA_AVALON_PIO_DATA(NIOS_HEADER_CONN_BASE, 0);
}

void prj5() {
	uart_init(2400, false);

	while (1) {
		printf("%c\n", uart_getc());
	}
}

int main()
{
//	prj1();
//	prj2();
	prj3_1();
//	prj3_2();
//	prj3_3();
// prj4();
//	prj5();
}
