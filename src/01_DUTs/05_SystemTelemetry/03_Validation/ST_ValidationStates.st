
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_ValidationStates *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/03_Validation *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_ValidationStates
	
	PURPOSE:
	A comprehensive system telemetry structure that aggregates the validation
	states (Success, Error, Neutral) for all configurable adaptive logic parameters.
	
	It is designed to track whether the operator's input values from the HMI/Visu
	fall within the permitted normative ranges. This structure maps every
	configurable parameter (such as phase timings, lane weights, and extension
	coefficients) to its corresponding validation state.
	
	In the project architecture, it is primarily used by the SettingsManager
	to validate the HMI edit buffers and provide direct visual feedback (e.g.,
	red/green highlighting) to the user interface before changes are applied.
==================================================================== *)
TYPE ST_ValidationStates :
STRUCT
	aeStaticTrPhaseGreenTimings					: T_aeValidationStateStaticTrPhaseGreenTimings_ENUM;
	aaeStaticTrPhaseGreenTimingsExtensionCoeffs	: T_aaeValidationStateStaticTrPhaseGreenTimingsExtensionCoeffs_ENUM;
	aePedPhaseTimings							: T_aeValidationStatePedPhaseTimings_ENUM;
	aeNormativeTrLaneWeights					: T_aeValidationStateNormativeTrLaneWeights_ENUM;
	aeTrPhaseExtensionThresholdCoeffs			: T_aeValidationStateTrPhaseExtensionThresholdCoeffs_ENUM;
	aeReferenceObjectReferenceWeights			: T_aeValidationStateRefObjectReferenceWeights_ENUM;
	eMinTrPhaseGreenTime						: E_ValidationStates;
	eTrPhaseFlowGapTime							: E_ValidationStates;
	eWaitTimeAfterFault							: E_ValidationStates;
END_STRUCT
END_TYPE