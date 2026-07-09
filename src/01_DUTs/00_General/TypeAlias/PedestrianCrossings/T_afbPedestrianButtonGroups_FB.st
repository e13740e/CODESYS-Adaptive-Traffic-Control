
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_afbPedestrianButtonGroups_FB *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/PedestrianCrossings *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_afbPedestrianButtonGroups_FB
	
	PURPOSE:
	Alias for an array of pedestrian button group function blocks,
	mapped by pedestrian crossing.
==================================================================== *)
TYPE T_afbPedestrianButtonGroups_FB :
	ARRAY[E_PedestrianCrossing.Nr1..E_PedestrianCrossing.Nr4] OF FB_4400_PedBtnGroup;
END_TYPE