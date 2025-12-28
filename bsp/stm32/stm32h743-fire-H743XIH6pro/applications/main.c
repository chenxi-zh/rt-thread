/*
 * Copyright (c) 2006-2018, RT-Thread Development Team
 *
 * SPDX-License-Identifier: Apache-2.0
 *
 * Change Logs:
 * Date           Author       Notes
 * 2019-03-05     whj4674672   first version
 */

#include <rtthread.h>
#include <rtdevice.h>
#include <board.h>

/* defined the LED0 pin: PB1 */
#define LED_R    GET_PIN(B, 0)
/* defined the LED0 pin: PB1 */
#define LED_G    GET_PIN(A, 3)
/* defined the LED0 pin: PB1 */
#define LED_B    GET_PIN(B, 1)

int main(void)
{
    int count = 1;
    /* set LED0 pin mode to output */	
    rt_pin_mode(LED_R, PIN_MODE_OUTPUT);
    rt_pin_mode(LED_G, PIN_MODE_OUTPUT);
    rt_pin_mode(LED_B, PIN_MODE_OUTPUT);
	
    while (count++)
    {
        rt_pin_write(LED_R, PIN_HIGH);
        rt_thread_mdelay(500);
        // rt_pin_write(LED_R, PIN_LOW);
        // rt_thread_mdelay(500);
        // rt_pin_write(LED_G, PIN_HIGH);
        // rt_thread_mdelay(500);
        // rt_pin_write(LED_G, PIN_LOW);
        // rt_thread_mdelay(500);
        // rt_pin_write(LED_B, PIN_HIGH);
        // rt_thread_mdelay(500);
        // rt_pin_write(LED_B, PIN_LOW);
        // rt_thread_mdelay(500);
    }
    return RT_EOK;
}
