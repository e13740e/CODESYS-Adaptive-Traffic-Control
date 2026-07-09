
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_asValidationMessageTrPhaseExtensionThresholdCoeffs_STRING *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/03_Validation/05_TrPhaseExtensionThresholdCoeffs *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_asValidationMessageTrPhaseExtensionThresholdCoeffs_STRING
	
	PURPOSE:
	Alias for an array of validation messages for traffic phase extension threshold coefficients.
==================================================================== *)
TYPE T_asValidationMessageTrPhaseExtensionThresholdCoeffs_STRING :
	ARRAY[E_StaticTrPhaseLoadThreshold.Basic..E_StaticTrPhaseLoadThreshold.Maximum] OF STRING;
END_TYPE