
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_AdaptiveDiagnostics *)
(* Device/PLC Logic/Application/01_DUTs/03_Traffic_Orchestrator/AdaptiveLogic/ST_AdaptiveDiagnostics *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_AdaptiveDiagnostics
	
	PURPOSE:
	Diagnostic structure for adaptive logic.
==================================================================== *)
TYPE ST_AdaptiveDiagnostics :
STRUCT
	// --- Timestamps ---
	todPhaseChangeTime						: TOD; // Time when transition to new phase was triggered (Skip/Extension)
	todDecisionNextPhaseSkipTime			: TOD; // Time when phase SKIP trigger was activated
	todDecisionNextPhaseExtensionTime		: TOD; // Time when phase EXTENSION trigger was activated
	todDecisionCurrentPhaseEarlyTermTime	: TOD; // Time when early termination trigger was activated

	// --- Input Data (Context as seen by logic) ---
	eCurrentStaticTrPhase				: E_StaticTrafficPhase;
	eNextStaticTrPhaseCandidate			: E_StaticTrafficPhase;
	eNextStaticTrPhaseActual			: E_StaticTrafficPhase;

	// --- GROUP 1: Optimization (Skipping & Extension) ---
	stPhaseOptimization					: ST_PhaseOptimizationDiagnostics;
	// --- GROUP 2: Termination (Green Termination) ---
	stPhaseEarlyTermination				: ST_PhaseEarlyTerminationDiagnostics;
	
	stCurrentStaticPhaseMonitoring		: ST_CurrentStaticPhaseMonitoring;
	
	// --- Statistics ---
	udiTotalSkipsCounter				: UDINT; // Counter for skips
	udiTotalExtensionsCounter			: UDINT; // Counter for extensions
	udiTotalEarlyTerminationsCounter	: UDINT; // Counter for early terminations
END_STRUCT
END_TYPE