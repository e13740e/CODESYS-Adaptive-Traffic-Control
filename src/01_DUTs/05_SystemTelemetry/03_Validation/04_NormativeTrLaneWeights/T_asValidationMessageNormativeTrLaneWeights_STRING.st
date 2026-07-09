
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_asValidationMessageNormativeTrLaneWeights_STRING *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/03_Validation/04_NormativeTrLaneWeights *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_asValidationMessageNormativeTrLaneWeights_STRING
	
	PURPOSE:
	Alias for an array of validation messages for normative traffic lane weights.
==================================================================== *)
TYPE T_asValidationMessageNormativeTrLaneWeights_STRING :
	ARRAY[E_TrafficLane.Nr1..E_TrafficLane.Nr10] OF STRING;
END_TYPE