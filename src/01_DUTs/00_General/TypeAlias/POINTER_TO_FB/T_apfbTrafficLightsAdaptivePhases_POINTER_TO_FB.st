
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_apfbTrafficLightsAdaptivePhases_POINTER_TO_FB *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/POINTER_TO_FB *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_apfbTrafficLightsAdaptivePhases_POINTER_TO_FB
	
	PURPOSE:
	Alias for an array of pointers to universal traffic light blocks,
	mapped by adaptive traffic phase.
==================================================================== *)
TYPE T_apfbTrafficLightsAdaptivePhases_POINTER_TO_FB :
	ARRAY [E_AdaptiveTrafficPhase.F2_3..E_AdaptiveTrafficPhase.F4_1] OF POINTER TO FB_4111_UniversalTrTrafficLight;
END_TYPE