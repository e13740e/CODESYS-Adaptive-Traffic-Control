
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_HMI_NextPhaseSkipDecision *)
(* Device/PLC Logic/Application/01_DUTs/03_Traffic_Orchestrator/AdaptiveLogic/ST_AdaptiveDiagnostics *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_HMI_NextPhaseSkipDecision
	
	PURPOSE:
	Decision on skipping the next traffic phase.
==================================================================== *)
TYPE E_HMI_NextPhaseSkipDecision :
(
	Waiting				:= 0, // Gray widget (No decision yet)
	CandidateApproved	:= 1, // Green widget (Will be started)
	CandidateSkipped	:= 2  // Red widget (Skipped due to lack of demand)
) INT;
END_TYPE