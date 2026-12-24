/*
 * "Hello World" example.
 *
 * This example prints 'Hello from Nios II' to the STDOUT stream. It runs on
 * the Nios II 'standard', 'full_featured', 'fast', and 'low_cost' example
 * designs. It runs with or without the MicroC/OS-II RTOS and requires a STDOUT
 * device in your system's hardware.
 * The memory footprint of this hosted application is ~69 kbytes by default
 * using the standard reference design.
 *
 * For a reduced footprint version of this template, and an explanation of how
 * to reduce the memory footprint for a given application, see the
 * "small_hello_world" template.
 *
 */

#include <stdio.h>
#include <system.h>
#include <altera_avalon_pio_regs.h>

#define PROJECT_08

#ifdef PROJECT_01
int main()
{
  printf("Hello World!\n");
  return 0;
}
#endif

#ifdef PROJECT_02
int main()
{
  printf("Hello World!\n");
  return 0;
}
#endif

#ifdef PROJECT_03
int main()
{
	int val;
	/* Read data from pin */
	val = IORD_ALTERA_AVALON_PIO_DATA(NIOS_UARTRX_BASE);
	IOWR_ALTERA_AVALON_PIO_DATA(NIOS_UARTTX_BASE, val);
}
#endif

#ifdef PROJECT_04

#define BAUD_RATE 300
#define NBIT 8
#define NSTOPBIT 1
#define NOPARITY 0
#define EVENPARITY 1
#define ODDPARITY 2
#define PARITY NOPARITY
#define SAMPLING_PIN NIOS_HEADER_CONN_BASE
// #define DEBUG

int main()
{
	int tps = alt_timestamp_freq();
	int tpb = tps / BAUD_RATE;
	int tphb = tpb / 2;
  int total_bits = 1 + NBIT + (PARITY != 0 ? 1 : 0) + NSTOPBIT;

	printf("TPS: %d, TPB: %d, TPHB: %d\n", tps, tpb, tphb);

	int val;
	while (1) {
	  val = IORD_ALTERA_AVALON_PIO_DATA(NIOS_UARTRX_BASE) & 0x01;
	  if (val == 0) {
#ifdef DEBUG
			IOWR_ALTERA_AVALON_PIO_DATA(SAMPLING_PIN, 1);
			alt_timestamp_start();
			while (alt_timestamp() < tphb) {}
			IOWR_ALTERA_AVALON_PIO_DATA(SAMPLING_PIN, 0);
#endif

      int result = 0;

			alt_timestamp_start();
			while (alt_timestamp() < tphb) {}

			for (int i = 0; i < total_bits; i++) {
				IOWR_ALTERA_AVALON_PIO_DATA(SAMPLING_PIN, 1);
				val = IORD_ALTERA_AVALON_PIO_DATA(NIOS_UARTRX_BASE) & 0x01;
				if (i > 0 && i < total_bits - NSTOPBIT) {
					result = result | (val << (i-1));
				}
				IOWR_ALTERA_AVALON_PIO_DATA(SAMPLING_PIN, 0);
				alt_timestamp_start();
				while (alt_timestamp() < tpb) {}
			}
			printf("%x - %c\n", result , result);
		}
	}

	return 0;
}
#endif

#ifdef PROJECT_05

#define NBIT 8
#define NSTOPBIT 1
#define NOPARITY 0
#define EVENPARITY 1
#define ODDPARITY 2
#define PARITY NOPARITY
#define SAMPLING_PIN NIOS_HEADER_CONN_BASE
// #define DEBUG

int main()
{
  int total_bits = 1 + NBIT + (PARITY != 0 ? 1 : 0) + NSTOPBIT;

	int val, nops_count, result = 0, cnt = 0;
	while (1) {
		IOWR_ALTERA_AVALON_PIO_DATA(SAMPLING_PIN, 1);
		val = IORD_ALTERA_AVALON_PIO_DATA(NIOS_UARTRX_BASE) & 0x01;
		IOWR_ALTERA_AVALON_PIO_DATA(SAMPLING_PIN, 0);

		if (val == 0 || cnt > 0) {
			if (cnt == 0) {
				cnt++;
				__asm__("nop");
				__asm__("nop");
				__asm__("nop");
				__asm__("nop");
				__asm__("nop");
				__asm__("nop");
				__asm__("nop");
			}
			else if (cnt >= total_bits - 1) {
				cnt = 0;
				printf("%x - %c\n", result, result);
				result = 0;
			}
			else {
				result = result | (val << (cnt - 1));
				cnt++;
			}
    }
  }

	return 0;
}
#endif

#ifdef PROJECT_06
int main()
{
  printf("Hello World!\n");
  return 0;
}
#endif

#ifdef PROJECT_07
int main()
{
  printf("Hello World!\n");
  return 0;
}
#endif

#ifdef PROJECT_08

#define NBIT 8
#define NSTOPBIT 1
#define NOPARITY 0
#define EVENPARITY 1
#define ODDPARITY 2
#define PARITY NOPARITY
#define SAMPLING_PIN NIOS_HEADER_CONN_BASE
// #define DEBUG

int main()
{
  int total_bits = 1 + NBIT + (PARITY != 0 ? 1 : 0) + NSTOPBIT;

	int val, result = 0, cnt = 0, parity = 0;
	while (1) {
		IOWR_ALTERA_AVALON_PIO_DATA(SAMPLING_PIN, 1);
		val = IORD_ALTERA_AVALON_PIO_DATA(NIOS_UARTRX_BASE) & 0x01;
		IOWR_ALTERA_AVALON_PIO_DATA(SAMPLING_PIN, 0);

		if (val == 0 || cnt > 0) {
			if (cnt == 0) {
				cnt++;
				__asm__("nop");
				__asm__("nop");
				__asm__("nop");
				__asm__("nop");
				__asm__("nop");
				__asm__("nop");
				__asm__("nop");
				__asm__("nop");
				__asm__("nop");
			}
			else if (cnt >= total_bits) {
				cnt = 0;
				printf("%x - %c [PARITY: %x == %x]\n", result, result, parity, val);
				result = 0;
				parity = 0;
			}
			else {
				result = result | (val << (cnt - 1));
				parity = (parity ^ val) & 0x1;
				cnt++;
			}
		}
	}

	return 0;
}
#endif
