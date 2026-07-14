
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_1220_CameraSelfTestAndFailureSimulator *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/03_POUs_ *)
(* ============================================================ *)
(* ====================================================================
	POU/FB: FB_1220_CameraSelfTestAndFailureSimulator
	
	PURPOSE:
	Simulates the self-test behavior and failure scenarios of a camera.
	Based on the specified reliability percentage, it returns either the
	correct reference weight or a simulated erroneous measurement.
==================================================================== *)
FUNCTION_BLOCK FB_1220_CameraSelfTestAndFailureSimulator
VAR_INPUT
    inlrRefObjectReferenceWeightValue			: LREAL; // Input to receive the "correct" value, allowing individual configuration of each camera.
    iniCameraCorrectOperationChancePercentage	: INT;   // Input to configure camera reliability, allowing external control of the simulation.
    inuliInitialSeed							: ULINT;
END_VAR
VAR_OUTPUT
    qlrMeasuredRefObjectWeight					: LREAL; // Output simulating a real sensor that returns a single measured value.
END_VAR
VAR
    _fbCorrectnessOrFailureSimulation			: FB_1211_BoolRandomGenerator;		// Internal block for making the "failure or normal operation" decision based on probability.
    _fbRefObjectWeightErrorValueSimulation		: FB_1212_RandomNumberGenerator;	// Internal block for generating an implausible value in case of a simulated failure.
END_VAR

(* --- Implementation FB_1220_CameraSelfTestAndFailureSimulator --- *)
_fbCorrectnessOrFailureSimulation(											// First, make a decision whether the camera operates correctly in this cycle. This is the main condition determining the subsequent logic.
    iniPercentageChanceForTRUE	:= iniCameraCorrectOperationChancePercentage,
    inuliInitialSeed		:= inuliInitialSeed	);

IF _fbCorrectnessOrFailureSimulation.qxGeneratedResult_BOOL THEN			// This statement implements two behavior scenarios: normal and erroneous.

    qlrMeasuredRefObjectWeight := inlrRefObjectReferenceWeightValue;    	// This is the normal operation path, simulating a perfect measurement.
ELSE

    _fbRefObjectWeightErrorValueSimulation(    								// This is the simulated failure path. Error generation occurs only when needed.
        inlrMinimum        	:= 0.0,
        inlrMaximum        	:= 4.0,
        inuliInitialSeed	:= (inuliInitialSeed + 1), 						// Using a different seed makes the error sequence independent.    
		qlrGeneratedRandomValue => qlrMeasuredRefObjectWeight	);

    IF qlrMeasuredRefObjectWeight = inlrRefObjectReferenceWeightValue THEN	// This check ensures that the simulated "error" is actually an error.
        qlrMeasuredRefObjectWeight := qlrMeasuredRefObjectWeight + 0.5;		// It excludes the rare case where a random erroneous value might match the reference one.
    END_IF
END_IF