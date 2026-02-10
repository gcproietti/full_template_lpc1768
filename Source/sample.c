/*----------------------------------------------------------------------------
 * Name:    sample.c
 * Gabriele Mincigrucci
 *----------------------------------------------------------------------------*/
#include "sample.h"
/* -------------------------------------------------------------------------
   EXTERNAL VARIABLES & FLAGS
   ------------------------------------------------------------------------- */
/* Flag volatile aggiornato da IRQ_RIT.c quando i pulsanti sono debouncati */
extern volatile int buttons_flag;


/* -------------------------------------------------------------------------
   EXTERNAL ASM FUNCTIONS DEFINITIONS
   (Definite in ASM_functs.s)
   ------------------------------------------------------------------------- */


/*----------------------------------------------------------------------------
  Main Program
 *----------------------------------------------------------------------------*/
int main (void) {
    SystemInit();   
    LED_init();         /* Inizializza GPIO per LED */
    BUTTON_init();      /* Inizializza Interrupts EINT0, EINT1, EINT2 */
    joystick_init();    /* Inizializza GPIO Joystick */ 
	
		set_RIT_with_period(0.05);
    enable_RIT();

while(1){	}
}