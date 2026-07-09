
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_apfbPedestrianLights_POINTER_TO_FB *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/POINTER_TO_FB *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_apfbPedestrianLights_POINTER_TO_FB
	
	PURPOSE:
	Alias for an array of pointers to pedestrian traffic light blocks,
	mapped by pedestrian crossing.
==================================================================== *)
TYPE T_apfbPedestrianLights_POINTER_TO_FB :
	ARRAY[E_PedestrianCrossing.Nr1..E_PedestrianCrossing.Nr4] OF POINTER TO FB_4310_PedTrafficLight;
END_TYPE