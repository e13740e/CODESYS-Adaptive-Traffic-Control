
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_artrPedButtonGroupAtCrossing_R_TRIG *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/PedestrianCrossings/PedestrianCrossingGroup *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_artrPedButtonGroupAtCrossing_R_TRIG
	
	PURPOSE:
	Alias for an array of R_TRIG triggers for a group of pedestrian
	buttons at a single crossing.
==================================================================== *)

TYPE T_artrPedButtonGroupAtCrossing_R_TRIG :
	ARRAY[E_PedestrianButton.PK_1..E_PedestrianButton.PK_6] OF R_TRIG;
END_TYPE