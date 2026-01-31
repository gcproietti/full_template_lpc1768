/*----------------------------------------------------------------------------
 * Name:    sample.c
 * Purpose: to control led through debounced buttons and Joystick
 * - key1 switches on the led at the left of the current led on, 
 * - it implements a circular led effect,
 * - joystick UP function returns to initial configuration (led11 on) .
 * Note(s): this version supports the LANDTIGER Emulator
 * Author:  Paolo BERNARDI - PoliTO - last modified 15/12/2020
 *----------------------------------------------------------------------------
 *
 * This software is supplied "AS IS" without warranties of any kind.
 *
 * Copyright (c) 2017 Politecnico di Torino. All rights reserved.
 *----------------------------------------------------------------------------*/
                  
#include <stdio.h>
#include "LPC17xx.h"                    /* LPC17xx definitions                */
#include "led/led.h"
#include "button_EXINT/button.h"
#include "timer/timer.h"
#include "RIT/RIT.h"
#include "joystick/joystick.h"
#include "sample.h"

#ifdef SIMULATOR
extern uint8_t ScaleFlag; // <- ScaleFlag needs to be visible in order for the emulator to find the symbol
#endif

/*----------------------------------------------------------------------------
  Main Program
 *----------------------------------------------------------------------------*/
int main (void) {
    
    SystemInit();                                   /* System Initialization (i.e., PLL)  */
        
    /* LED Initialization */
    LED_init();                                     
    
    /* BUTTON Initialization */
    BUTTON_init();                                  
    
    /* Joystick Initialization */
    joystick_init();                                
    
    /* RIT Initialization */
    // Inizializza il RIT per il debouncing (es. 50ms = 0x004C4B40 ticks a 100MHz/4)
    init_RIT(0x004C4B40); 
    enable_RIT();                                   /* Abilita il RIT */
    
    /* TIMER0 Initialization */
    // Imposta il Timer 0 per generare un interrupt ogni 1 secondo
    // Parametri: TimerNum, MatchReg, SRImatchReg (1=Int, 3=Int+Reset), Interval (s)
    // Nota: La funzione init_timer moltiplica Interval * 25MHz internamente.
    init_timer(TIMER0, 0, 3, 1);                    /* 3 = Interrupt + Reset on Match */
    enable_timer(TIMER0);                           /* Abilita il Timer 0 */

    /* Power Management Configuration
       Imposta il processore in modalità power-down quando in attesa
    */
    LPC_SC->PCON |= 0x1;                            /* power-down mode */
    LPC_SC->PCON &= 0xFFFFFFFFD;                        
        
    while (1) {                                     /* Loop forever */    
        __ASM("wfi");                               /* Wait For Interrupt */
    }

}