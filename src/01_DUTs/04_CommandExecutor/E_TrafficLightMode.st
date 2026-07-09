
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_TrafficLightMode *)
(* Device/PLC Logic/Application/01_DUTs/04_CommandExecutor *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_TrafficLightMode
	
	PURPOSE:
	Defines two fundamentally different operating algorithms for the
	universal traffic light (FB_UniversalTrafficLight).
	
	APPLICATION:
	Used as an input parameter for the traffic light, allowing higher-level
	logic (phase managers) to dynamically switch the traffic light's
	behavior between autonomous and managed modes.
==================================================================== *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_TrafficLightMode :
(
	Standard,	(* 	Standard (autonomous) mode.
					Green signal duration is determined by the internal traffic light timer based on the passed time setting (in_t_Time_Green). *)
	Adaptive	(* 	Adaptive (managed) mode.
					Traffic light ignores its internal timer for the green phase.
					Green signal duration is fully controlled by an external enable flag (in_b_EnableGreen). *)
);
END_TYPE