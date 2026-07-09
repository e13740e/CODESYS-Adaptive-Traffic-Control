
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_aeLEDPedButtonsAtCrossing_ENUM *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/PedestrianCrossings/PedestrianCrossingGroup *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_aeLEDPedButtonsAtCrossing_ENUM
	
	PURPOSE:
	Alias for an array representing the LED states of pedestrian
	buttons at a single crossing.
==================================================================== *)
TYPE T_aeLEDPedButtonsAtCrossing_ENUM :
ARRAY[E_PedestrianButton.PK_1..E_PedestrianButton.PK_6] OF E_PedButtonLEDState;
END_TYPE