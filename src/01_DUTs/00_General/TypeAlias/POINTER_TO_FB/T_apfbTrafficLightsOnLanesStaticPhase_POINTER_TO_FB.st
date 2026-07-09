
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_apfbTrafficLightsOnLanesStaticPhase_POINTER_TO_FB *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/POINTER_TO_FB *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_apfbTrafficLightsOnLanesStaticPhase_POINTER_TO_FB
	
	PURPOSE:
	Alias for an array of pointers to universal traffic light blocks,
	mapped by lane within a specific static traffic phase.
==================================================================== *)
TYPE T_apfbTrafficLightsOnLanesStaticPhase_POINTER_TO_FB :
	ARRAY [E_StaticTrPhaseLane.First..E_StaticTrPhaseLane.Second] OF POINTER TO FB_4111_UniversalTrTrafficLight;
END_TYPE