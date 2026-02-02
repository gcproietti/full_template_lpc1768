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
extern int next_state(int state, int mask,int* mem_dest);
extern int CheckAndClearButton(int btn_index, int press_type);
int volatile state = 174;
int volatile mask = 174;
int dest = 0;
int* mem_dest = &dest;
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
	int contro = 0;
while(1){	
	 contro = CheckAndClearButton(0,shortPress);	
	if(contro){
			state = next_state(state,mask,mem_dest);
			LED_Out(state);
		}
	
	}
}