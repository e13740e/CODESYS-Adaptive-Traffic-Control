
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_CurrentStaticPhaseMonitoring *)
(* Device/PLC Logic/Application/01_DUTs/03_Traffic_Orchestrator/AdaptiveLogic/ST_AdaptiveDiagnostics *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_CurrentStaticPhaseMonitoring
	
	PURPOSE:
	Monitoring structure for the current static phase.
==================================================================== *)
TYPE ST_CurrentStaticPhaseMonitoring :
STRUCT
							// --- Identification ---
	eActivePhase			: E_StaticTrafficPhase;
	eAppliedExtensionCoeff	: E_StaticTrPhaseGreenExtensionCoefficient;
	
							// --- Time parameters ---
	tBaseGreen				: TIME; // Norm from configuration
	tCalculatedGreen		: TIME; // Actual (Norm * Coefficient)
	tGreenTimeElapsed		: TIME; // Timer (Elapsed Time)
	tGreenTimeRemaining		: TIME; // Timer (Remaining Time)
	
							// --- Flags (for visualization) ---
	xIsPhaseExtended		: BOOL; // Static: (Calculated > Base) - "Is more time scheduled?"
	xIsExtensionHappening	: BOOL; // Dynamic: (Elapsed > Base) - "Have we crossed the norm boundary?"
END_STRUCT
END_TYPE