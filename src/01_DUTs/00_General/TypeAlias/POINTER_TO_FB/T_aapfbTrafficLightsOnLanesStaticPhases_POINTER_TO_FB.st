
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_aapfbTrafficLightsOnLanesStaticPhases_POINTER_TO_FB *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/POINTER_TO_FB *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_aapfbTrafficLightsOnLanesStaticPhases_POINTER_TO_FB
	
	PURPOSE:
	Alias for an array of arrays of pointers to universal traffic light blocks,
	mapped by static traffic phase and lane within that phase.
	
	APPLICATION:
	Implemented as an array of arrays (instead of a standard 2D array)
	to allow operating with array slices and passing specific phase slices
	to functions/methods.
==================================================================== *)
TYPE T_aapfbTrafficLightsOnLanesStaticPhases_POINTER_TO_FB :
	ARRAY[E_StaticTrafficPhase.F1..E_StaticTrafficPhase.F4]
	   OF ARRAY[E_StaticTrPhaseLane.First..E_StaticTrPhaseLane.Second]
		   OF POINTER TO FB_4111_UniversalTrTrafficLight;
END_TYPE