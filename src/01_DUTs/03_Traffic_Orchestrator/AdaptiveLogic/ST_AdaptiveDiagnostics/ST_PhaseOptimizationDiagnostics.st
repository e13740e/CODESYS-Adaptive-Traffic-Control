
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_PhaseOptimizationDiagnostics *)
(* Device/PLC Logic/Application/01_DUTs/03_Traffic_Orchestrator/AdaptiveLogic/ST_AdaptiveDiagnostics *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_PhaseOptimizationDiagnostics
	
	PURPOSE:
	Diagnostics for phase optimization.
==================================================================== *)
TYPE ST_PhaseOptimizationDiagnostics :
STRUCT
												// --- Video surveillance system data validation result ---
	xCameraDataValid							: BOOL;
	xNoCarsOnLanesOfNextPhase					: BOOL; // No vehicles on the lanes of the candidate phase
	xNoPendingPedestrianCalls					: BOOL; // No active pedestrian calls mapped to the candidate phase

												// --- Phase Skipping ---
	xDecisionSkipNextStaticTrPhase				: BOOL;
	eHMI_NextPhaseSkipDecision 					: E_HMI_NextPhaseSkipDecision;

												// --- Phase Extension ---
	xDecisionExtendNextStaticTrPhase			: BOOL;
	eHMI_NextPhaseExtensionDecision				: E_HMI_NextPhaseExtensionDecision;
	eDecisionExtensionCoeffNextStaticTrPhase	: E_StaticTrPhaseGreenExtensionCoefficient;
	lrLocalLoadCoeffStaticTrPhase				: LREAL; // Calculated local coefficient
	lrGlobalLoadCoeffStaticTrPhase				: LREAL; // Calculated global coefficient
	
									// --- Colors for HMI (Format: 16#FF_RR_GG_BB) ---
	dwHmiSkipDecisionColor			: DWORD := 16#20FFFFFF; // Color of skip widget (Gray/Green/Red)
	dwHmiExtensionDecisionColor		: DWORD := 16#20FFFFFF; // Color of extension widget (Gray/Green/Orange)
	
END_STRUCT
END_TYPE