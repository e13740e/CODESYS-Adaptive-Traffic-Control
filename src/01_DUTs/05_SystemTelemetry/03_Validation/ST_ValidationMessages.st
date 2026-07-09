
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_ValidationMessages *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/03_Validation *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_ValidationMessages
	
	PURPOSE:
	A comprehensive system telemetry structure that aggregates the human-readable
	validation messages (e.g., "Value out of range", "Accepted") for all 
	configurable adaptive logic parameters.
	
	It works in parallel with ST_ValidationStates to provide descriptive text 
	feedback when the operator's input values from the HMI/Visu are validated
	against normative bounds. This structure maps every configurable parameter
	to its corresponding feedback string.
	
	In the project architecture, it is populated by the SettingsManager 
	and is directly bound to text fields in the user interface, ensuring the 
	operator understands exactly why a specific input was rejected or accepted.
==================================================================== *)
TYPE ST_ValidationMessages :
STRUCT
	asStaticTrPhaseGreenTimings					: T_asValidationMessageStaticTrPhaseGreenTimings_STRING;
	aasStaticTrPhaseGreenTimingsExtensionCoeffs	: T_aasValidationMessageStaticTrPhaseGreenTimingsExtensionCoeffs_STRING;
	asPedPhaseTimings							: T_asValidationMessagePedPhaseTimings_STRING;
	asNormativeTrLaneWeights					: T_asValidationMessageNormativeTrLaneWeights_STRING;
	asTrPhaseExtensionThresholdCoeffs			: T_asValidationMessageTrPhaseExtensionThresholdCoeffs_STRING;
	asRefObjectReferenceWeights					: T_asValidationMessageRefObjectReferenceWeights_STRING;
	sMinTrPhaseGreenTime						: STRING;
	sTrPhaseFlowGapTime							: STRING;
	sWaitTimeAfterFault							: STRING;
END_STRUCT
END_TYPE
