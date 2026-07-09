
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_HMI_CurrentTrPhaseEarlyTerminationDecision *)
(* Device/PLC Logic/Application/01_DUTs/03_Traffic_Orchestrator/AdaptiveLogic/ST_AdaptiveDiagnostics *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_HMI_CurrentTrPhaseEarlyTerminationDecision
	
	PURPOSE:
	Decision on the early termination of the current phase.
==================================================================== *)
TYPE E_HMI_CurrentTrPhaseEarlyTerminationDecision :
(
	Waiting						:= 0, // Waiting.
	MinTimeProcessing			:= 1, // Step 1: Minimum green time is being processed. Lanes are not monitored yet. (Gray widget)
	FlowMonitoring				:= 2, // Step 2: Min. time elapsed. Monitoring started: waiting for vehicles to clear. (Yellow/Blue widget)
	GapTimeCountdown			:= 3, // Step 3: Vehicles cleared. Gap timer started and is counting down. (Orange widget)
	EarlyTerminationApproved	:= 4  // Step 4: Gap time expired (and there is demand). Decision made, green is terminated. (Green or Red widget)
) INT;
END_TYPE