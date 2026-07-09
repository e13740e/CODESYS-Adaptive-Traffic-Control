
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_GeneralAdaptiveLogicConfig *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/01_ST_General *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_GeneralAdaptiveLogicConfig
	
	PURPOSE:
	A core system configuration structure that encapsulates the general settings and 
	parameters for the adaptive traffic control logic.
	
	This structure holds fundamental parameters required for real-time traffic 
	orchestration, including normative lane weights, load threshold coefficients, 
	reference object weights, and critical timing constraints (like minimum green 
	time and flow gap times). It is used globally by the TrafficPlanner to calculate 
	dynamic phase prolongations based on actual traffic loads.
==================================================================== *)
TYPE ST_GeneralAdaptiveLogicConfig :
STRUCT
    alrNormativeTrLaneWeights				: T_alrTrafficLanes_LREAL;
    arLoadThresholdCoeffsOfStaticTrPhases	: T_arGreenExtensionThresholdCoeffs_LREAL;
    alrRefObjectReferenceWeights			: T_alrTestReferenceObjects_LREAL;
    tMinTrPhaseGreenTime					: TIME;
    tTrPhaseFlowGapTime						: TIME;
END_STRUCT
END_TYPE