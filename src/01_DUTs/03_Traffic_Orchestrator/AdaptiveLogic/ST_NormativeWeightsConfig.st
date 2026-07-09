
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_NormativeWeightsConfig *)
(* Device/PLC Logic/Application/01_DUTs/03_Traffic_Orchestrator/AdaptiveLogic *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_NormativeWeightsConfig
	
	PURPOSE:
	Stores "normative" traffic weight values that serve as a baseline
	for comparison in adaptive logic algorithms.
	
	APPLICATION:
	Part of the overall adaptive logic configuration. Used to calculate
	local and global load coefficients in the Phase Extension algorithm.
==================================================================== *)
TYPE ST_NormativeWeightsConfig :
STRUCT
	alrNormativeWeightsAdaptiveTrPhases	: T_alrAdaptiveTrafficPhase_LREAL;	// Array storing the normative (expected) traffic weight for each individual adaptive traffic phase.
	alrNormativeWeightsStaticTrPhases	: T_alrStaticTrafficPhases_LREAL;	// Array storing the normative (expected) traffic weight for each individual static traffic phase.
	lrNormativeIntersectionWeight		: LREAL;							// Total normative traffic weight for the entire intersection as a whole.
END_STRUCT
END_TYPE