
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_asValidationMessagePedPhaseTimings_STRING *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/03_Validation/03_PedPhaseTimings *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_asValidationMessagePedPhaseTimings_STRING
	
	PURPOSE:
	Alias for an array of validation messages for pedestrian phase timings.
==================================================================== *)
TYPE T_asValidationMessagePedPhaseTimings_STRING :
	ARRAY[E_PedestrianCrossing.Nr1..E_PedestrianCrossing.Nr4] OF STRING;
END_TYPE