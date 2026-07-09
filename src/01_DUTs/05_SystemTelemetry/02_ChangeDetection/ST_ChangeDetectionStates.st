
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_ChangeDetectionStates *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/02_ChangeDetection *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_ChangeDetectionStates
	
	PURPOSE:
	A comprehensive system telemetry structure containing boolean flags for every 
	configurable adaptive logic parameter, indicating whether its value has been changed.
	
	It continuously compares the operator's current HMI edit buffer against the 
	persisted/active configuration. If a discrepancy is detected (i.e., a user edit 
	is in progress), the corresponding flag is set to TRUE. This drives the save 
	prompt logic and triggers the widget color updates.
==================================================================== *)
TYPE ST_ChangeDetectionStates :
STRUCT
	axStaticTrPhaseGreenTimings					: T_axChangeDetStateStaticTrPhaseGreenTimings_BOOL;
	aaxStaticTrPhaseGreenTimingsExtensionCoeffs	: T_aaxChangeDetStateStaticTrPhaseGreenTimingsExtensionCoeffs_BOOL;
	axPedPhaseTimings							: T_axChangeDetStatePedPhaseTimings_BOOL;
	axNormativeTrLaneWeights					: T_axChangeDetStateNormativeTrLaneWeights_BOOL;
	axTrPhaseExtensionThresholdCoeffs			: T_axChangeDetStateTrPhaseExtensionThresholdCoeffs_BOOL;
	axRefObjectReferenceWeights					: T_axChangeDetStateRefObjectReferenceWeights_BOOL;
	xMinTrPhaseGreenTime						: BOOL;
	xTrPhaseFlowGapTime							: BOOL;
	xWaitTimeAfterFault							: BOOL;
END_STRUCT
END_TYPE