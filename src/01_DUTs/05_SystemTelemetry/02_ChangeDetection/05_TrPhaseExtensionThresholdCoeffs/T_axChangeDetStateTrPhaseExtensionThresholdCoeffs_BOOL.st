
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_axChangeDetStateTrPhaseExtensionThresholdCoeffs_BOOL *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/02_ChangeDetection/05_TrPhaseExtensionThresholdCoeffs *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_axChangeDetStateTrPhaseExtensionThresholdCoeffs_BOOL
	
	PURPOSE:
	Alias for an array of change detection states for traffic phase extension threshold coefficients.
==================================================================== *)
TYPE T_axChangeDetStateTrPhaseExtensionThresholdCoeffs_BOOL :
	ARRAY[E_StaticTrPhaseLoadThreshold.Basic..E_StaticTrPhaseLoadThreshold.Maximum] OF BOOL;
END_TYPE