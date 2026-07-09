
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_afbPedestrianLightsAtCrossings_FB *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/PedestrianCrossings *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_afbPedestrianLightsAtCrossings_FB
	
	PURPOSE:
	Alias for an array of pedestrian traffic light function blocks,
	mapped by pedestrian crossing.
==================================================================== *)
TYPE T_afbPedestrianLightsAtCrossings_FB :
	ARRAY[E_PedestrianCrossing.Nr1..E_PedestrianCrossing.Nr4] OF FB_4310_PedTrafficLight;
END_TYPE