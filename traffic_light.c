#include "stdbool.h"
#include <stdio.h>
#include<windows.h>

/*
 * traffic_light.c
 *
 * Cycle-based high-level model of a traffic light controller.
 * Written as a reference before the RTL design: one pass of the
 * for loop represents one clock cycle.
 *
 * Sequence: RED (20) -> GREEN (50) -> YELLOW (20) -> RED, in cycles
 *
 * C code                    Hardware
 * ------------------------  -----------------------
 * current_state             State register
 * count_time_run            Counter register
 * first switch (limit)      Limit multiplexer
 * count_time_run++          Adder
 * if (count ... limit)      Comparator
 * count_time_run = 0        Synchronous counter reset
 * second switch             Next-state logic
 *
 * Limitation: no pedestrian button or motion sensor.
 *
 * Build: gcc -Wall -Wextra traffic_light.c -o traffic_light
 * Author: Ryan ...
 */

typedef enum  { RED, GREEN, YELLOW } traffic_light_state;
    traffic_light_state current_state = RED;

    int count_time_run = 0;
    int limit = 0;


int main(void)
{
    // i reprensent the clock cycle. NB it is just for simulation
    // Main loop for traffic light control
    
        for(int i = 0; i < 180; i++)
            {
        //Limit multiplexer: select the duration of the current state
        switch (current_state)
        {
            case GREEN: 
            limit = 50; 
                break;
            case YELLOW:
                    limit = 20;                
                break;
            case RED:
            limit = 20;
                break;  
            default:
                break;
        }
            // printing which state we are
                printf("cycle %d  state %d  count %d  limit %d\n",i, current_state, count_time_run, limit);
                // Comparator: has the current state lasted long enough? 
                if (count_time_run == limit - 1)
                { 
                     count_time_run = 0; 
                     // next stage logicmkf
                    switch (current_state)
                    {
                    case GREEN:
                    current_state = YELLOW ;  
                        break;
                    case YELLOW:            
                // Transition to RED     
                current_state = RED;    
                    break;
                    case RED:
                // Transition to GREEN
                current_state = GREEN;
                    break;
                default:
                        break;
                    }
                }
                else
                {
                    count_time_run ++;
                }
        
    }
    return 0;
}
             