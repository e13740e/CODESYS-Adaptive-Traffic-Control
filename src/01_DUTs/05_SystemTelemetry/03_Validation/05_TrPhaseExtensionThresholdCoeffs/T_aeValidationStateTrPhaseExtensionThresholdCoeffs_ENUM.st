
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_aeValidationStateTrPhaseExtensionThresholdCoeffs_ENUM *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/03_Validation/05_TrPhaseExtensionThresholdCoeffs *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_aeValidationStateTrPhaseExtensionThresholdCoeffs_ENUM
	
	PURPOSE:
	Alias for an array of validation states for traffic phase extension threshold coefficients.
==================================================================== *)
TYPE T_aeValidationStateTrPhaseExtensionThresholdCoeffs_ENUM :
	ARRAY[E_StaticTrPhaseLoadThreshold.Basic..E_StaticTrPhaseLoadThreshold.Maximum] OF E_ValidationStates;
END_TYPE