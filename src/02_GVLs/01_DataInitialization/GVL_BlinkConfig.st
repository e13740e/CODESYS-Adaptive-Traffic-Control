
(* ============================================================ *)
(* POU/FB/DUT/GVL: GVL_BlinkConfig *)
(* Device/PLC Logic/Application/02_GVLs/01_DataInitialization *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: GVL_BlinkConfig
	
	PURPOSE:
	Centralized repository for all timing parameters that determine the 
	operating frequency of system clock generators (blinkers).
	
	Provides a single point for configuring the blinking frequency of all 
	visual elements in the system (LED indicators, traffic light emergency 
	signals), ensuring their synchronous and easily adjustable behavior.
==================================================================== *)
{attribute 'qualified_only'}
VAR_GLOBAL
	gatIntervals : T_atTickIntervals_TIME :=
		[
			T#500MS,	(*  Time setpoint for half period of 1 Hz generator.
							With 500 ms, the full period is 1 second (500 ms TRUE + 500 ms FALSE).
							Used for standard blinking (e.g., button indicators, emergency yellow). *)
						
			T#250MS,	(*  Time setpoint for half period of 2 Hz generator.
							With 250 ms, the full period is 0.5 seconds (250 ms TRUE + 250 ms FALSE).
							Used for fast blinking (e.g., warning green for pedestrians). *)
			T#100MS,	(*  Time setpoint for half period of 5 Hz generator.
							With 100 ms, the full period is 0.2 seconds (100 ms TRUE + 100 ms FALSE).
							Used for audio accompaniment of SOLID green signal for pedestrians. *)
	
			T#50MS		(*  Time setpoint for half period of 10 Hz generator.
							With 50 ms, the full period is 0.1 seconds (50 ms TRUE + 50 ms FALSE).
							Used for audio accompaniment of BLINKING green signal for pedestrians. *)	
		];
END_VAR