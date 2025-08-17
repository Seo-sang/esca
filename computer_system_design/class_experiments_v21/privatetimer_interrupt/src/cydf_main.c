/*
 * cydf_main.c
 *
 *  Created on: 2014. 8. 15.
 *      Author: Soojung
 */

unsigned volatile int * gpio_led = (unsigned int *) 0x41210000;

int cydf_main()
{

 int count;

 while (1) {

	for (count=0; count < 0x1000000; count++) ;

	*gpio_led = 0x55;

	for (count=0; count < 0x1000000; count++) ;

	*gpio_led = 0xAA;

 }
	return 0;
}
