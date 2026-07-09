
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_arGreenExtensionThresholdCoeffs_LREAL *)
(* Device/PLC Logic/Application/01_DUTs/03_Traffic_Orchestrator/AdaptiveLogic *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_arGreenExtensionThresholdCoeffs_LREAL
	
	PURPOSE:
	Alias for an array of LREAL values representing green extension
	threshold coefficients, mapped by load thresholds.
==================================================================== *)
TYPE T_arGreenExtensionThresholdCoeffs_LREAL :
	ARRAY[E_StaticTrPhaseLoadThreshold.Basic..E_StaticTrPhaseLoadThreshold.Maximum] OF LREAL;
END_TYPE