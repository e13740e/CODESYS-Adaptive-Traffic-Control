
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_axPedButtonGroupAtCrossing_BOOL *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/PedestrianCrossings/PedestrianCrossingGroup *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_axPedButtonGroupAtCrossing_BOOL
	
	PURPOSE:
	Alias for an array of BOOL values representing the states of a
	group of pedestrian buttons at a single crossing.
==================================================================== *)
TYPE T_axPedButtonGroupAtCrossing_BOOL :
	ARRAY[E_PedestrianButton.PK_1..E_PedestrianButton.PK_6] OF BOOL;
END_TYPE