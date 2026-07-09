
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_aaxLEDPedButtonsAtCrossings_BOOL *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/PedestrianCrossings *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_aaxLEDPedButtonsAtCrossings_BOOL
	
	PURPOSE:
	Alias for a 2D array of BOOL representing the LED states (on/off)
	of pedestrian buttons at pedestrian crossings.
==================================================================== *)
TYPE T_aaxLEDPedButtonsAtCrossings_BOOL :
	ARRAY[E_PedestrianCrossing.Nr1..E_PedestrianCrossing.Nr4] OF ARRAY [E_PedestrianButton.PK_1..E_PedestrianButton.PK_6] OF BOOL;
END_TYPE