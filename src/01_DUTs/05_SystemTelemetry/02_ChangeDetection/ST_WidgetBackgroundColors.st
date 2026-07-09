
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_WidgetBackgroundColors *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/02_ChangeDetection *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_WidgetBackgroundColors
	
	PURPOSE:
	A comprehensive system telemetry structure mapping every configurable parameter 
	to its current UI background color represented as a DWORD.
	
	Based on the boolean flags in ST_ChangeDetectionStates and the validation 
	results from ST_ValidationStates, the SettingsManager computes the appropriate 
	color (e.g., Yellow for unsaved changes, Red for errors, White/Transparent 
	for neutral). The HMI elements bind directly to these variables to dynamically 
	update their appearance.
==================================================================== *)
TYPE ST_WidgetBackgroundColors :
STRUCT
	adwStaticTrPhaseGreenTimings					: T_adwWidgetBgColorStaticTrPhaseGreenTimings_DWORD;
	aadwStaticTrPhaseGreenTimingsExtensionCoeffs	: T_aadwWidgetBgColorStaticTrPhaseGreenTimingsExtensionCoeffs_DWORD;
	adwPedPhaseTimings								: T_adwWidgetBgColorPedPhaseTimings_DWORD;
	adwNormativeTrLaneWeights						: T_adwWidgetBgColorNormativeTrLaneWeights_DWORD;
	adwTrPhaseExtensionThresholdCoeffs				: T_adwWidgetBgColorTrPhaseExtensionThresholdCoeffs_DWORD;
	adwRefObjectReferenceWeights					: T_adwWidgetBgColorRefObjectReferenceWeights_DWORD;
	dwMinTrPhaseGreenTime							: DWORD;
	dwTrPhaseFlowGapTime							: DWORD;
	adwWaitTimeAfterFault							: DWORD;
END_STRUCT
END_TYPE