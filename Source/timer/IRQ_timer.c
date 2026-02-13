/*********************************************************************************************************
**--------------File Info---------------------------------------------------------------------------------
** File name:           IRQ_timer.c
** Last modified Date:  2014-09-25
** Last Version:        V1.00
** Descriptions:        functions to manage T0 and T1 interrupts
** Correlated files:    timer.h
**--------------------------------------------------------------------------------------------------------
*********************************************************************************************************/
#include "LPC17xx.h"
#include "timer.h"
#include "led/led.h"

#include "GLCD/GLCD.h" 
#include "TouchPanel/TouchPanel.h"

#ifndef __C99__
uint8_t i;
#endif

/******************************************************************************
** Function name:		Timer0_IRQHandler
**
** Descriptions:		Timer/Counter 0 interrupt handler
**
** parameters:			None
** Returned value:		None
**
******************************************************************************/

void TIMER0_IRQHandler (void)
{
    if(LPC_TIM0->IR & 1) 
    { 
        /* --- INIZIO CODICE AGGIUNTO --- */
        
//        static int clear_counter = 0;
//
//        if(getDisplayPoint(&display, Read_Ads7846(), &matrix))
//        {
//            if(display.y < 280)  // Drawing area
//            {
//                // Draw thicker point (center + 6 adjacent pixels)
//                static const int8_t offsets[7][2] = {{0,0}, {1,1}, {-1,-1}, {1,0}, {-1,0}, {0,1}, {0,-1}};
//                
//                for(i = 0; i < 7; i++)
//                
//                    TP_DrawPoint(display.x + offsets[i][0], display.y + offsets[i][1]);
//                
//                if(clear_counter > 0)
//                {
//                    GUI_Text(200, 0, (uint8_t *) "     ", Blue, Blue);  // Clear counter display
//                    clear_counter = 0;
//                }
//            }
//            else if(display.y <= 0x13E)  // Clear area (y between 280 and 318)
//            {
//                clear_counter++;
//                
//                if(clear_counter % 20 == 0)  // Update every 0.1 sec (20 * 500us)
//                {
//                    char time_str[5];
//                    sprintf(time_str, "%4d", clear_counter / 20);
//                    GUI_Text(200, 0, (uint8_t *) time_str, White, Blue);
//                    
//                    if(clear_counter == 200)  // 1 second elapsed
//                    {
//                        LCD_Clear(Black);
//                        GUI_Text(0, 280, (uint8_t *) " touch here : 1 sec to clear ", Blue, White);
//                        clear_counter = 0;
//                    }
//                }
//            }
//        }
        
        /* --- FINE CODICE AGGIUNTO --- */
        LPC_TIM0->IR = 1;   // Chiudi la chiamata (pulisci la bandierina dell'interrupt)
    }
    else if(LPC_TIM0->IR & 2)  // MR1
    {
        // your code	
        LPC_TIM0->IR = 2;  // clear interrupt flag 
    }
    else if(LPC_TIM0->IR & 4)  // MR2
    {
        // your code	
        LPC_TIM0->IR = 4;  // clear interrupt flag 
    }
    else if(LPC_TIM0->IR & 8)  // MR3
    {
        // your code	
        LPC_TIM0->IR = 8;  // clear interrupt flag 
    }
    
    return;
}

/******************************************************************************
** Function name:		Timer1_IRQHandler
**
** Descriptions:		Timer/Counter 1 interrupt handler
**
** parameters:			None
** Returned value:		None
**
******************************************************************************/
void TIMER1_IRQHandler (void)
{
	if(LPC_TIM1->IR & 1) 	  	 // MR0
	{ 
		// your code	
		LPC_TIM1->IR = 1;				 //clear interrupt flag
	}
	else if(LPC_TIM1->IR & 2){ // MR1
		// your code	
		LPC_TIM1->IR = 2;				 // clear interrupt flag 
	}
	else if(LPC_TIM1->IR & 4){ // MR2
		// your code	
		LPC_TIM1->IR = 4;				 // clear interrupt flag 
	}
	else if(LPC_TIM1->IR & 8){ // MR3
		// your code	
		LPC_TIM1->IR = 8;				 // clear interrupt flag 
	} 

	return;
}

/******************************************************************************
** Function name:		Timer2_IRQHandler
**
** Descriptions:		Timer/Counter 2 interrupt handler
**
** parameters:			None
** Returned value:		None
**
******************************************************************************/
void TIMER2_IRQHandler (void)
{
	if(LPC_TIM2->IR & 1) 	   	 // MR0
	{ 
		// your code	
		LPC_TIM2->IR = 1;				 //clear interrupt flag
	}
	else if(LPC_TIM2->IR & 2){ // MR1
		// your code	
		LPC_TIM2->IR = 2;				 // clear interrupt flag 
	}	
	else if(LPC_TIM2->IR & 4){ // MR2
		// your code	
		LPC_TIM2->IR = 4;				 // clear interrupt flag 
	}
	else if(LPC_TIM2->IR & 8){ // MR3
		// your code	
		LPC_TIM2->IR = 8;				 // clear interrupt flag 
	} 
	
  return;
}


/******************************************************************************
** Function name:		Timer3_IRQHandler
**
** Descriptions:		Timer/Counter 3 interrupt handler
**
** parameters:			None
** Returned value:		None
**
******************************************************************************/
void TIMER3_IRQHandler (void)
{
	if(LPC_TIM3->IR & 1) 		   // MR0
	{ 
		// your code	
		LPC_TIM3->IR = 1;				 //clear interrupt flag
	}
	else if(LPC_TIM3->IR & 2){ // MR1
		// your code	
		LPC_TIM3->IR = 2;				 // clear interrupt flag 
	}
	else if(LPC_TIM3->IR & 4){ // MR2
		// your code	
		LPC_TIM3->IR = 4;				 // clear interrupt flag 
	}
	else if(LPC_TIM3->IR & 8){ // MR3
		// your code	
		LPC_TIM3->IR = 8;				 // clear interrupt flag 
	} 
	
  return;
}




/******************************************************************************
**                            End Of File
******************************************************************************/