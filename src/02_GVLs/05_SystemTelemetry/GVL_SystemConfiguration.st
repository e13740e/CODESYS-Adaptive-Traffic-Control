
(* ============================================================ *)
(* POU/FB/DUT/GVL: GVL_SystemConfiguration *)
(* Device/PLC Logic/Application/02_GVLs/05_SystemTelemetry *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: GVL_SystemConfiguration
	
	PURPOSE:
	Global configuration list serving as the operational heart of the system.
	
	It instantiates the master ST_SystemConfiguration object (`gstConfiguration`), 
	which holds the active operational parameters (timings, coefficients, schedules) 
	for the entire intersection. It also maintains counters for detecting structural 
	or operational changes, triggering telemetry updates across the PLC.
==================================================================== *)
{attribute 'qualified_only'}
VAR_GLOBAL
	
	// Update counter for initialization changes
	guiTrafficStructureChangesCounter : UINT := 0;
	
	// Update counter for operational settings changes
	guiOperationalSettingsChangesCounter : UINT := 0;
	
	// General configuration of intersection settings
	gstConfiguration : ST_SystemConfiguration :=
	(
		// Configuration of static traffic phases settings
		stStaticTrPhases :=
		(     
			// Global array storing a set of timing settings for each of the four static traffic phases.
			astTimings :=
			[
				(tRedYellow := GVL_CONST.ctTrRedYellow, tGreen := T#15S, tYellow := GVL_CONST.ctTrYellow), // F1
				(tRedYellow := GVL_CONST.ctTrRedYellow, tGreen := T#15S, tYellow := GVL_CONST.ctTrYellow), // F2
				(tRedYellow := GVL_CONST.ctTrRedYellow, tGreen := T#15S, tYellow := GVL_CONST.ctTrYellow), // F3
				(tRedYellow := GVL_CONST.ctTrRedYellow, tGreen := T#15S, tYellow := GVL_CONST.ctTrYellow)  // F4
			],
	
			// Global array storing coefficients for green light extension.
			astGreenExtensionCoeff :=	
			[
				[(iFractionNumerator := 1, iFractionDenominator := 1),(iFractionNumerator := 4, iFractionDenominator := 3),(iFractionNumerator := 5, iFractionDenominator := 3)],	// F1
				[(iFractionNumerator := 1, iFractionDenominator := 1),(iFractionNumerator := 4, iFractionDenominator := 3),(iFractionNumerator := 5, iFractionDenominator := 3)],	// F2
				[(iFractionNumerator := 1, iFractionDenominator := 1),(iFractionNumerator := 4, iFractionDenominator := 3),(iFractionNumerator := 5, iFractionDenominator := 3)],	// F3
				[(iFractionNumerator := 1, iFractionDenominator := 1),(iFractionNumerator := 4, iFractionDenominator := 3),(iFractionNumerator := 5, iFractionDenominator := 3)]		// F4
			]
		),
			
		// Configuration of pedestrian crossings
		stPedPhases :=
		(
			// Timing settings for pedestrian phases
			astPedTimings :=
			[
				(tGreenSolid := T#12S, tGreenBlinking := T#3S), // Nr1/f1p
				(tGreenSolid := T#12S, tGreenBlinking := T#3S), // Nr2/f2p
				(tGreenSolid := T#12S, tGreenBlinking := T#3S), // Nr3/f3p
				(tGreenSolid := T#12S, tGreenBlinking := T#3S)  // Nr4/f4p
			],
			// Array storing the daily schedule for automatic activation.
			astAutoRequestBySchedule :=
			[	
				(xModeOn := FALSE, todStartTime := TOD#10:31:00, todEndTime := TOD#17:00:00),	// Nr1
				(xModeOn := FALSE, todStartTime := TOD#10:31:00, todEndTime := TOD#23:00:00),	// Nr2
				(xModeOn := FALSE, todStartTime := TOD#10:31:00, todEndTime := TOD#16:30:00),	// Nr3
				(xModeOn := FALSE, todStartTime := TOD#10:31:00, todEndTime := TOD#21:00:00)	// Nr4
			],
			// Array of flags for manual (dispatcher) forced activation.
			axDispatcherManualAutoRequestOn := [FALSE, FALSE, FALSE, FALSE]
		),	
			
		// Configuration of parameters for adaptive logic
		stAdaptiveLogic :=
		(
			alrNormativeTrLaneWeights         			:= [5.0, 10.0, 5.0, 10.0, 5.0, 5.0, 10.0, 5.0, 5.0, 10.0],
			arLoadThresholdCoeffsOfStaticTrPhases	 	:= [1.3, 1.8],
			alrRefObjectReferenceWeights				:= [1.0, 1.5, 1.0, 2.0, 3.0, 2.0, 1.0, 3.0],
			tMinTrPhaseGreenTime						:= T#15S,
			tTrPhaseFlowGapTime							:= T#5S
		),
		
		// Time to clear the intersection after fault
		tWaitTimeAfterFault := T#3S 
		);
END_VAR