
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_AdaptiveLogicConfig_GVL *)
(* Device/PLC Logic/Application/01_DUTs/03_Traffic_Orchestrator/AdaptiveLogic *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_AdaptiveLogicConfig_GVL
	
	PURPOSE:
	Combines all configuration parameters required for the operation of
	the adaptive logic block into a single container.
	
	APPLICATION:
	An instance of this structure is passed to the input of the adaptive
	logic, providing it with all necessary settings, thresholds, and
	reference values for making decisions regarding phase cycle optimization.
==================================================================== *)
TYPE ST_AdaptiveLogicConfig_GVL :
STRUCT
											// --- Parameters for Phase Extension ---
	alrNormativeTrLaneWeights				: T_alrTrafficLanes_LREAL;					// Structure storing an array of normative traffic weights for each individual static traffic lane.
	arGreenExtensionThresholdCoefficients	: T_arGreenExtensionThresholdCoeffs_LREAL; 	// Structure with threshold values ("significant" and "critical" exceedance) used to make decisions on the degree of phase extension.
	alrReferenceObjectReferenceWeights		: T_alrTestReferenceObjects_LREAL; 			// Array of reference values of "weight" for static reference objects; used to validate data from the video analytics system.
	tMinTrPhaseGreenTime					: TIME; 									// Minimum guaranteed time during which the green signal cannot be interrupted, even in the absence of traffic.
	tTrPhaseFlowGapTime						: TIME; 									// Time of vehicle absence on inductive loops, after which a "gap" in the flow is detected, which is one of the conditions for early termination of the green signal.
END_STRUCT
END_TYPE