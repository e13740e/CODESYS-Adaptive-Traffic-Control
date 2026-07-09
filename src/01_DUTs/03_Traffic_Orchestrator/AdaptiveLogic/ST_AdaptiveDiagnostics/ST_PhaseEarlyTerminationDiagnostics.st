
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_PhaseEarlyTerminationDiagnostics *)
(* Device/PLC Logic/Application/01_DUTs/03_Traffic_Orchestrator/AdaptiveLogic/ST_AdaptiveDiagnostics *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_PhaseEarlyTerminationDiagnostics
	
	PURPOSE:
	Diagnostics for phase early termination.
==================================================================== *)
TYPE ST_PhaseEarlyTerminationDiagnostics :
STRUCT
	// --- Early termination of static traffic phase (Green Termination) ---
	xDecisionTerminateCurrentGreenPhase	: BOOL;
	eHMI_EarlyTerminationDecision		: E_HMI_CurrentTrPhaseEarlyTerminationDecision;
	xConditionMinGreenTimeElapsed		: BOOL; // Has the minimum time elapsed?
	xConditionFlowGapTimeElapsed		: BOOL; // Is there a flow gap?
	xConditionPedPhaseCallActive		: BOOL; // Is there demand on other directions?
	dwHmiEarlyTerminationColor			: DWORD := 16#20FFFFFF; // Color of termination widget (Gray/Yellow/Orange/Red)
END_STRUCT
END_TYPE