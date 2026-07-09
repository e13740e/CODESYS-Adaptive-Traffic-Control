
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_aeValidationStateNormativeTrLaneWeights_ENUM *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/03_Validation/04_NormativeTrLaneWeights *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_aeValidationStateNormativeTrLaneWeights_ENUM
	
	PURPOSE:
	Alias for an array of validation states for normative traffic lane weights.
==================================================================== *)
TYPE T_aeValidationStateNormativeTrLaneWeights_ENUM :
	ARRAY[E_TrafficLane.Nr1..E_TrafficLane.Nr10] OF E_ValidationStates;
END_TYPE