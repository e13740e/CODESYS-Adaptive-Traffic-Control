
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_aaxPhysPedestrianLightsAtCrossings_BOOL *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/PedestrianCrossings/Phys *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_aaxPhysPedestrianLightsAtCrossings_BOOL
	
	PURPOSE:
	Alias for an array of arrays of BOOL representing the physical states
	of pedestrian traffic lights at pedestrian crossings.
	
	APPLICATION:
	Implemented as an array of arrays (instead of a standard 2D array)
	to allow operating with array slices and passing specific phase slices
	to functions/methods.
==================================================================== *)
TYPE T_aaxPhysPedestrianLightsAtCrossings_BOOL :
	ARRAY [E_PedestrianCrossing.Nr1..E_PedestrianCrossing.Nr4] OF ARRAY [E_PhysPedestrianLightsAtCrossing.Nr1..E_PhysPedestrianLightsAtCrossing.Nr4] OF BOOL;
END_TYPE