/*----------------------------------------------------------------------------
 * Name:    sample.c
 * Gabriele Mincigrucci
 *----------------------------------------------------------------------------*/
#include "sample.h"
/* -------------------------------------------------------------------------
   EXTERNAL VARIABLES & FLAGS
   ------------------------------------------------------------------------- */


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
	ADC_init();					/* ADC returns a 12bit value (0x000 -> 0xFFF) */
	
	// LCD and TouchPanel configuration
	LCD_Initialization();
  //TP_Init();
	//TouchPanel_Calibrate();
	LCD_Clear(Black);
	//--------------------------------
	
	set_RIT_with_period(0.05);
	enable_RIT();

//while(1){}

	LPC_SC->PCON |= 0x1;									/* power-down	mode										*/
	LPC_SC->PCON &= ~(0x2);						
	SCB->SCR |= 0x2;				/* set SLEEPONEXIT */
	
	__ASM("wfi");
}