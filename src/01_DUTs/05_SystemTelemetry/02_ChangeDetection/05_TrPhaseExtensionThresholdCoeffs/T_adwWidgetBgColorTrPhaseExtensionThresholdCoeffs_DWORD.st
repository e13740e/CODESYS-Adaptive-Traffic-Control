
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_adwWidgetBgColorTrPhaseExtensionThresholdCoeffs_DWORD *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/02_ChangeDetection/05_TrPhaseExtensionThresholdCoeffs *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_adwWidgetBgColorTrPhaseExtensionThresholdCoeffs_DWORD
	
	PURPOSE:
	Alias for an array of widget background colors for traffic phase extension threshold coefficients.
==================================================================== *)
TYPE T_adwWidgetBgColorTrPhaseExtensionThresholdCoeffs_DWORD :
	ARRAY[E_StaticTrPhaseLoadThreshold.Basic..E_StaticTrPhaseLoadThreshold.Maximum] OF DWORD;
END_TYPE