
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_axPedestrianCrossings_BOOL *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/PedestrianCrossings *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_axPedestrianCrossings_BOOL
	
	PURPOSE:
	Alias for an array of BOOL values, mapped by pedestrian crossing.
==================================================================== *)
TYPE T_axPedestrianCrossings_BOOL :
	ARRAY[E_PedestrianCrossing.Nr1..E_PedestrianCrossing.Nr4] OF BOOL;
END_TYPE