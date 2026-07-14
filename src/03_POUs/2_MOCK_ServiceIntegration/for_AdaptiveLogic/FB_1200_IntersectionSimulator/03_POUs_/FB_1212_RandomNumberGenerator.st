
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_1212_RandomNumberGenerator *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/03_POUs_ *)
(* ============================================================ *)
(* ====================================================================
	POU/FB: FB_1230_RandomNumberGenerator
	
	PURPOSE:
	A pseudo-random number generator utilizing the Xorshift algorithm.
	Provides a uniformly distributed random value within a specified range
	and with a specified rounding step.
==================================================================== *)
FUNCTION_BLOCK FB_1212_RandomNumberGenerator
VAR_INPUT
    inxGeneratorOn		: BOOL	:= TRUE;	// Input that allows "freezing" the generator without resetting its state.
    inlrMinimum			: LREAL := 0.0;     // Minimum limit of the range; the LREAL type provides flexibility.
    inlrMaximum			: LREAL := 16.0;    // Maximum limit of the range.
	inlrRoundingStep	: LREAL := 0.5;		// Rounding step.
    inuliInitialSeed	: ULINT := 1;       // Seed provided externally to control the uniqueness of the sequence.
END_VAR
VAR_OUTPUT
    qlrGeneratedRandomValue	: LREAL;    
END_VAR
VAR
	_uliStepsCountInGenerationRange	: ULINT;
	_uliGeneratorMemory				: ULINT;
	_uliRawRandomValue				: ULINT;
	_uliRandomIndex					: ULINT;
	_udintTempRandom				: UDINT; 	// New temporary variable for a 32-bit value.
	_lrNormalizedRandomValue		: LREAL;
    _xInitialized					: BOOL;     // Utility flag to ensure one-time initialization of the seed.
END_VAR

(* --- Implementation FB_1212_RandomNumberGenerator --- *)
IF NOT _xInitialized THEN							// --- Step 1: Generator state initialization (executed once) ---
    _uliGeneratorMemory := inuliInitialSeed;
    IF _uliGeneratorMemory = 0 THEN					// A very important check for Xorshift! The state cannot be zero.
       _uliGeneratorMemory := 1337;					// Or any other arbitrary non-zero number.
    END_IF;    
    _xInitialized := TRUE;
END_IF;

IF NOT inxGeneratorOn THEN							// --- Step 2: Enable check ---
    RETURN;											// Optimization to save CPU resources.
END_IF;

															// Step 3: Calculation of the number of steps.
_uliStepsCountInGenerationRange := LREAL_TO_ULINT((inlrMaximum - inlrMinimum) / inlrRoundingStep) + 1;

															// Step 4: Obtaining the "raw" 64-bit random number.
_uliGeneratorMemory := _uliGeneratorMemory XOR SHL(_uliGeneratorMemory, 13);
_uliGeneratorMemory := _uliGeneratorMemory XOR SHR(_uliGeneratorMemory, 7);
_uliGeneratorMemory := _uliGeneratorMemory XOR SHL(_uliGeneratorMemory, 17);

_uliRawRandomValue := _uliGeneratorMemory;

															// Step 5: Normalization to the [0.0, 1.0) range.
_lrNormalizedRandomValue := ULINT_TO_LREAL(_uliRawRandomValue) / 18446744073709551616.0; // Using 2^64.

															// Step 6: Scaling to the [0, N-1] index.
_uliRandomIndex := LINT_TO_ULINT(F_LrealFloor(_lrNormalizedRandomValue * ULINT_TO_LREAL(_uliStepsCountInGenerationRange)));


													
IF _uliRandomIndex >= _uliStepsCountInGenerationRange THEN	// Step 7: Protection against out-of-bounds.
    _uliRandomIndex := _uliStepsCountInGenerationRange - 1;
END_IF;

															// Step 8: Calculation of the final value.
qlrGeneratedRandomValue := inlrMinimum + (ULINT_TO_LREAL(_uliRandomIndex) * inlrRoundingStep);