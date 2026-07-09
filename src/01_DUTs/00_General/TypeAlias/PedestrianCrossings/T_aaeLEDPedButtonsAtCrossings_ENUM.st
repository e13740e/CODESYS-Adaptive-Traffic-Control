
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_aaeLEDPedButtonsAtCrossings_ENUM *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/PedestrianCrossings *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_aaeLEDPedButtonsAtCrossings_ENUM
	
	PURPOSE:
	Alias for a 2D array representing the LED states of pedestrian
	buttons at pedestrian crossings.
==================================================================== *)
TYPE T_aaeLEDPedButtonsAtCrossings_ENUM :
ARRAY[E_PedestrianCrossing.Nr1..E_PedestrianCrossing.Nr4] OF ARRAY [E_PedestrianButton.PK_1..E_PedestrianButton.PK_6] OF E_PedButtonLEDState;
END_TYPE