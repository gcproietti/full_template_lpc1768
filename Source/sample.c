/*----------------------------------------------------------------------------
 * Name:    sample.c
 * Purpose: Control LED through buttons/joystick with Integrated Hardware Test
 * (Uses ONLY provided libraries: timer.h, led.h, button.h)
 *----------------------------------------------------------------------------*/
                  
#include <stdio.h>
#include "LPC17xx.h"                    
#include "led/led.h"
#include "button_EXINT/button.h"
#include "timer/timer.h"
#include "RIT/RIT.h"
#include "joystick/joystick.h"
#include "sample.h"

#ifdef SIMULATOR
extern uint8_t ScaleFlag; 
#endif

/* EXTERNAL FLAG FOR THE BUTTONS (KEY)
 * Definite in IRQ_button.c / lib_button.c
 */
extern volatile int buttons_flag;

/*----------------------------------------------------------------------------
  Funzione Helper: Delay usando le funzioni di libreria del Timer
  Nota: Assume PCLK = 25MHz (1 ms = 25000 ticks)
 *----------------------------------------------------------------------------*/
void delay_ms_lib(uint32_t ms) {
    uint32_t total_ticks = ms * 25000;
    
    /* 1. Resetta il timer (TCR = 0x02, bit reset alto) */
    reset_timer(0);
    
    /* 2. Abilita il timer (TCR = 0x01, rimuove reset e abilita conteggio) */
    enable_timer(0);
    
    /* 3. Attesa attiva usando la funzione di lettura */
    while(get_timer_value(0) < total_ticks);
}

/*----------------------------------------------------------------------------
  Main Program
 *----------------------------------------------------------------------------*/
int main (void) {
    
    int i;
    
    SystemInit();  /* Inizializzazione Sistema */
    LED_init();    /* Init LED */
		BUTTON_init(); /* Abilita interrupt pulsanti */
		joystick_init();                
    /* RIT: Necessario per il debouncing (riabilitazione interrupt bottoni) */
    init_RIT(0x004C4B40); 
    enable_RIT();
    /* -------------------------------------------------------------------------
       FASE 2: TEST INTERATTIVO PULSANTI
       Usa le variabili globali down_x impostate dagli handler in IRQ_button.c
       ------------------------------------------------------------------------- */
    
  
    if(CheckAndClearButton(KEY0,shortSress)) {
        LED_On(0);
    }else if(CheckAndClearButton(KEY0,longPress)){
				LED_On(1);
		}
    
    /* Timer 0: Configurazione definitiva con Interrupt (1 secondo) */
    /* Parametri: Timer 0, MatchReg 0, MCR=3 (Int+Reset), Interval=1s */
    //init_timer(0, 0, 3, 1);                            
    //enable_timer(0);          

    /* Power Management */
    LPC_SC->PCON |= 0x1;           
    LPC_SC->PCON &= 0xFFFFFFFFD;                        
        
    while (1) {      
        __ASM("wfi");              
    }
}