
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_1211_BoolRandomGenerator *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/03_POUs_ *)
(* ============================================================ *)
(* ====================================================================
	POU/FB: FB_1211_BoolRandomGenerator
	
	PURPOSE:
	A simple pseudo-random generator that returns TRUE/FALSE based on a specified probability.
	Used to simulate events with a binary outcome, e.g. "vehicle present / vehicle missing".
==================================================================== *)
FUNCTION_BLOCK FB_1211_BoolRandomGenerator
VAR_INPUT
    iniPercentageChanceForTRUE	: INT := 50; // Chance of returning TRUE in %; 50 by default simulates a "fair coin".
	inuliInitialSeed			: ULINT;
END_VAR
VAR_OUTPUT
    qxGeneratedResult_BOOL		: BOOL;      // The final boolean result (TRUE/FALSE) for use in conditions.
END_VAR
VAR
    _fbInternalGenerator  		: FB_1212_RandomNumberGenerator; // Internal instance of the random generator; an example of composition for code reuse.
END_VAR

(* --- Implementation FB_1211_BoolRandomGenerator --- *)
											// Call the internal generator to get the "raw" value - a random number from 0 to 100.
_fbInternalGenerator(
    inxGeneratorOn			:= TRUE,
    inlrMinimum				:= 0.0,
    inlrMaximum				:= 100.0,
	inlrRoundingStep		:= 1.0,
    inuliInitialSeed	:= inuliInitialSeed
);
											// Direct comparison is the most efficient way to implement probability.
qxGeneratedResult_BOOL := _fbInternalGenerator.qlrGeneratedRandomValue < INT_TO_LREAL(iniPercentageChanceForTRUE);