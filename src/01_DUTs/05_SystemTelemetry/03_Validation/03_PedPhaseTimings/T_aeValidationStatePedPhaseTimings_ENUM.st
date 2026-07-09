
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_aeValidationStatePedPhaseTimings_ENUM *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/03_Validation/03_PedPhaseTimings *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_aeValidationStatePedPhaseTimings_ENUM
	
	PURPOSE:
	Alias for an array of validation states for pedestrian phase timings.
==================================================================== *)
TYPE T_aeValidationStatePedPhaseTimings_ENUM :
	ARRAY[E_PedestrianCrossing.Nr1..E_PedestrianCrossing.Nr4] OF E_ValidationStates;
END_TYPE