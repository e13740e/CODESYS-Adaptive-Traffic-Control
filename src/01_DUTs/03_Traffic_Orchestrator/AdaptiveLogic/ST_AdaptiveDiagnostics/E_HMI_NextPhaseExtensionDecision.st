
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_HMI_NextPhaseExtensionDecision *)
(* Device/PLC Logic/Application/01_DUTs/03_Traffic_Orchestrator/AdaptiveLogic/ST_AdaptiveDiagnostics *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_HMI_NextPhaseExtensionDecision
	
	PURPOSE:
	Decision on the extension of the next traffic phase.
==================================================================== *)
TYPE E_HMI_NextPhaseExtensionDecision :
(
	Waiting				:= 0, // Gray widget (No decision yet, waiting state)
	ExtensionApproved	:= 1, // Green widget (Positive decision: Phase will be extended)
	NoExtension			:= 2  // Red widget (Negative decision: No extension, base time)
) INT;
END_TYPE