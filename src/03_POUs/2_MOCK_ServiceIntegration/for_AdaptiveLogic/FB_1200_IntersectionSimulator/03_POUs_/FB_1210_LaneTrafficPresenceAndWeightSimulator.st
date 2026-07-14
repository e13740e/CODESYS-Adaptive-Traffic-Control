
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_1210_LaneTrafficPresenceAndWeightSimulator *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/03_POUs_ *)
(* ============================================================ *)
(* ====================================================================
	POU/FB: FB_1210_LaneTrafficPresenceAndWeightSimulator
	
	PURPOSE:
	Simulates the traffic flow on a single lane, generating vehicle arrivals,
	calculating queue weights, and managing the departure process.
	Also handles visualization dynamics.
==================================================================== *)
FUNCTION_BLOCK FB_1210_LaneTrafficPresenceAndWeightSimulator
VAR_INPUT
	instParams			: ST_LaneTrafficParams;
	instLaneVisuConfig	: ST_VisuLaneConfig;
	inlrMinChanceValue	: LREAL := 1;	
    inlrMaxChanceValue	: LREAL	:= 100; 
	inlrRoundingStep	: LREAL	:= 1;
    inuliInitialSeed	: ULINT;
END_VAR
VAR_OUTPUT
	qxVehiclePresentOnInductionLoop	: BOOL;   // Field for storing the presence state for a specific lane.
    qlrQueueTrafficWeightOnLane		: LREAL;  // Field for storing the queue weight for the same lane; groups related data.
	qiVehiclesCountOnLane			: INT;
	qstVisuObject					: T_astObjectsParamsForDynamicVisu_ST;
END_VAR
VAR
    _fbVehicleArrivalRandomnessGeneratorBOOL	: FB_1211_BoolRandomGenerator; // Internal block for simulating presence; an example of code reuse.
	_fbTrafficGapTimeValueGenerator_Empty		: FB_1212_RandomNumberGenerator;   // Internal block for generating weight; reuse of a basic tool.	
    _fbArrivedVehicleTypeSelectedIndexGenerator	: FB_1212_RandomNumberGenerator;   // Internal block for generating weight; reuse of a basic tool.
	_aVehiclesQueueOnLane						: T_aeVehicleTypesInQueue_ENUM;
	
	_xVehicleArrivedOnLane				: BOOL := FALSE;
	
	_lrArrivedVehicleWeightOnLane		: LREAL;
	_lrDepartedVehicleWeightFromLane	: LREAL;
	
	_eArrivedVehicleTypeOnLane			: E_VehicleType;
	_eDepartedVehicleTypeFromLane		: E_VehicleType;
	
	_eDepartureProcessState				: E_DepartureProcessState;
	
	_tMovementInterval_ArrivalTime		: TIME := T#0.5S;
	_tMovementInterval_DepartureTime	: TIME := T#0.5S;
		
	_tonArrivalCycleTimer 				: TON;	
	_tonDepartureCycleTimer 			: TON;
	_tonTrafficDepartureGapTimer		: TON;	

	_lrRandomVehicleTypeSelectedIndex	: LREAL;
	_iQueueIterator						: DINT;
END_VAR


(* --- Implementation FB_1210_LaneTrafficPresenceAndWeightSimulator --- *)
_tonArrivalCycleTimer(IN := NOT _tonArrivalCycleTimer.Q, PT := _tMovementInterval_ArrivalTime);

IF _tonArrivalCycleTimer.Q THEN	
																// Stage 1: First, randomly determine the arrival of a vehicle on the lane.
	_xVehicleArrivedOnLane	:= FALSE; 								// Reset value from previous cycle
	
	_fbVehicleArrivalRandomnessGeneratorBOOL(
		iniPercentageChanceForTRUE	:= instParams.iVehicleArrivalChance,
		inuliInitialSeed			:= inuliInitialSeed,
		qxGeneratedResult_BOOL 		=> _xVehicleArrivedOnLane	);	// Impulse about vehicle arrival
	
	
																// Stage 2: In case of vehicle arrival on the lane, determine its weight.
	IF _xVehicleArrivedOnLane AND qlrQueueTrafficWeightOnLane < instParams.lrMaxLaneTrafficWeight AND qiVehiclesCountOnLane < UPPER_BOUND(_aVehiclesQueueOnLane, 1) THEN
			
		_fbArrivedVehicleTypeSelectedIndexGenerator(				// Generation of a random value (1..100) for cumulative probability
			inlrMinimum         	:= inlrMinChanceValue,
			inlrMaximum				:= inlrMaxChanceValue,
			inlrRoundingStep		:= inlrRoundingStep,
			inuliInitialSeed		:= (inuliInitialSeed + 13), 				// Using a different seed makes weight generation independent of presence generation.
			qlrGeneratedRandomValue => _lrRandomVehicleTypeSelectedIndex	);	// Assign the random value as the cumulative probability value
		

		IF M10_TotalChancesSumEquals100() THEN
				_eArrivedVehicleTypeOnLane := M20_DetermineVehicleType(
												minlrVehicleTypeSelectedIndex := _lrRandomVehicleTypeSelectedIndex,
												minstVehicleArrivalChances	  := instParams.aiVehicleTypesArrivalChances	);
			ELSE
				_eArrivedVehicleTypeOnLane := M20_DetermineVehicleType(
												minlrVehicleTypeSelectedIndex := _lrRandomVehicleTypeSelectedIndex,
												minstVehicleArrivalChances	  := GVL_SimulationConstants.castCompositionProfiles[E_TrafficCompositionProfile.CITY_STANDARD]);
			END_IF
			
			qiVehiclesCountOnLane							:= qiVehiclesCountOnLane + 1;
			_aVehiclesQueueOnLane[qiVehiclesCountOnLane]	:= _eArrivedVehicleTypeOnLane;
			_lrArrivedVehicleWeightOnLane					:= GVL_CONST.calrVehicleWeight[_eArrivedVehicleTypeOnLane];
			qlrQueueTrafficWeightOnLane						:= qlrQueueTrafficWeightOnLane + _lrArrivedVehicleWeightOnLane;
			_tMovementInterval_ArrivalTime					:= instParams.atVehicleTypesArrivalTime[_eArrivedVehicleTypeOnLane];
		
	ELSE
		_fbTrafficGapTimeValueGenerator_Empty(
			inlrMinimum			:= TIME_TO_LREAL(instParams.stTrafficGapTime_Empty.tMin),
			inlrMaximum			:= TIME_TO_LREAL(instParams.stTrafficGapTime_Empty.tMax),
			inlrRoundingStep	:= 0.001,
			inuliInitialSeed	:= (inuliInitialSeed + 777) );
			
		_tMovementInterval_ArrivalTime := LREAL_TO_TIME(_fbTrafficGapTimeValueGenerator_Empty.qlrGeneratedRandomValue);
	END_IF
END_IF

CASE _eDepartureProcessState OF    

    E_DepartureProcessState.WAITING:    						// State 1: WAITING (Waiting for start conditions)
        
																	// Checking two conditions:
																		// 1. xGreenIsOn: Is movement allowed (traffic light)?
																		// 2. qiVehiclesCountOnLane > 0: Is there anyone to go?
        IF instParams.xGreenIsOn AND qlrQueueTrafficWeightOnLane > 0 AND qiVehiclesCountOnLane > 0 THEN
            
																	// Step 1: Determine the departure time of the first vehicle in the queue (index [1])
																		// Call the function that returns time depending on the vehicle type (e.g. Truck -> 6s, Car -> 2s)
			_eDepartedVehicleTypeFromLane := _aVehiclesQueueOnLane[LOWER_BOUND(_aVehiclesQueueOnLane, 1)];
			
            _tMovementInterval_DepartureTime := instParams.atVehicleTypesDepartureTime[_eDepartedVehicleTypeFromLane];
            
           														 	// Step 2: Transition to the active departure state
            _eDepartureProcessState := E_DepartureProcessState.DEPARTURE_IN_PROGRESS;
            
        END_IF

    
    E_DepartureProcessState.DEPARTURE_IN_PROGRESS:				// State 2: DEPARTURE IN PROGRESS (Vehicle has started moving and is going)
        _tonDepartureCycleTimer(IN := TRUE, PT := _tMovementInterval_DepartureTime);	// Start the timer. IMPORTANT: Here we no longer look at xGreenIsOn. 
																						// Even if the light switches to yellow/red, the vehicle must complete the maneuver.		

        IF _tonDepartureCycleTimer.Q THEN        					// Wait until the timer finishes counting
            _tonDepartureCycleTimer(IN := FALSE);            		// Prepare the timer (reset it for the next start)																	
			qlrQueueTrafficWeightOnLane := qlrQueueTrafficWeightOnLane - GVL_CONST.calrVehicleWeight[_eDepartedVehicleTypeFromLane];// Subtract vehicle weight from total lane weight
			
																	// SHIFTING. Iterate through array elements from the start, copying each next one to the previous until the second-to-last
			FOR _iQueueIterator := (LOWER_BOUND(_aVehiclesQueueOnLane, 1)) TO (qiVehiclesCountOnLane - 1) DO
				_aVehiclesQueueOnLane[_iQueueIterator] := _aVehiclesQueueOnLane[_iQueueIterator + 1];
			END_FOR;			

			_aVehiclesQueueOnLane[qiVehiclesCountOnLane] := E_VehicleType.NONE;				 // Clear the last cell, which is now a duplicate because it was copied to the second-to-last
			qiVehiclesCountOnLane						 := qiVehiclesCountOnLane - 1;		 // Decrease vehicle count
            _eDepartureProcessState						 := E_DepartureProcessState.WAITING; // 3. Return to the waiting state to check if the next one can go        
        END_IF
END_CASE

IF _tonDepartureCycleTimer.IN AND (_tonDepartureCycleTimer.ET > (_tMovementInterval_DepartureTime - instParams.tTrafficGapTimeAtDeparture)) THEN
	qxVehiclePresentOnInductionLoop := FALSE;
ELSIF qiVehiclesCountOnLane > 0 THEN
	qxVehiclePresentOnInductionLoop := TRUE;
ELSE
	qxVehiclePresentOnInductionLoop := FALSE;
END_IF

M30_VisuObjectsDynamics();

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M10_TotalChancesSumEquals100 *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/03_POUs_/FB_1210_LaneTrafficPresenceAndWeightSimulator *)
(* ------------------------------------------------------------ *)
METHOD M10_TotalChancesSumEquals100 : BOOL
VAR
	miIterator		: E_VehicleType;
	mChancesSum	: INT := 0;
END_VAR

(* --- Implementation M10_TotalChancesSumEquals100 --- *)
M10_TotalChancesSumEquals100 := FALSE;
mChancesSum := 0;

FOR miIterator := E_VehicleType._01_Motorcycle TO E_VehicleType._05_RoadTrain DO
	mChancesSum := mChancesSum + instParams.aiVehicleTypesArrivalChances[miIterator];
END_FOR

M10_TotalChancesSumEquals100 := mChancesSum = 100;

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M20_DetermineVehicleType *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/03_POUs_/FB_1210_LaneTrafficPresenceAndWeightSimulator *)
(* ------------------------------------------------------------ *)
METHOD M20_DetermineVehicleType : E_VehicleType
VAR_INPUT
	minlrVehicleTypeSelectedIndex	: LREAL;
	minstVehicleArrivalChances		: T_aiVehicleTypesArrivalChances;
END_VAR
VAR
	miVehicleTypeSelectedIndex	: INT;
	meVehicleIterator 			: E_VehicleType;
	miCumulativeChance			: INT := 0;
END_VAR

(* --- Implementation M20_DetermineVehicleType --- *)
miCumulativeChance := 0;															// 2. Check sequentially (Cumulative Check) for the value
miVehicleTypeSelectedIndex := LREAL_TO_INT(minlrVehicleTypeSelectedIndex);

FOR meVehicleIterator := E_VehicleType._01_Motorcycle TO E_VehicleType._05_RoadTrain DO
	miCumulativeChance := miCumulativeChance + minstVehicleArrivalChances[meVehicleIterator];
	
	IF miVehicleTypeSelectedIndex <= miCumulativeChance THEN
		M20_DetermineVehicleType := meVehicleIterator;
		RETURN;	
	END_IF
END_FOR

M20_DetermineVehicleType := E_VehicleType._02_Car;	// Fallback: If suddenly the chances sum < 100 or index > 100 (configuration error), return default value (e.g. Car or heaviest)

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M30_VisuObjectsDynamics *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/03_POUs_/FB_1210_LaneTrafficPresenceAndWeightSimulator *)
(* ------------------------------------------------------------ *)
METHOD M30_VisuObjectsDynamics
VAR
    miAccumulatedQueueLength	: INT := 0;
    miCurrentVehicleLength		: INT;
	miCurrentVehicleWidth 		: INT;
	miDistanceToPreviousVehicle	: INT;		
    meVehicleType				: E_VehicleType;
	mlrObjectWeight				: LREAL;
	
	    // Stop-line coordinates (lane center)
    miStopX : INT;
    miStopY : INT;
	
	miFirstVehicleDepartureDistance : INT;	
END_VAR

(* --- Implementation M30_VisuObjectsDynamics --- *)
miAccumulatedQueueLength := 0;
miFirstVehicleDepartureDistance := 0;
														// Stop-line initialization (should come from configuration, example for lane 1)
miStopX := instLaneVisuConfig.iStopLineX; 
miStopY := instLaneVisuConfig.iStopLineY;

FOR _iQueueIterator := LOWER_BOUND(_aVehiclesQueueOnLane, 1) TO UPPER_BOUND(_aVehiclesQueueOnLane, 1) DO
    
    meVehicleType := _aVehiclesQueueOnLane[_iQueueIterator];
    
    IF meVehicleType = E_VehicleType.NONE THEN
		
		qstVisuObject[_iQueueIterator].xVisible := FALSE;
	
	ELSE
        																	// 1. Write general data
        qstVisuObject[_iQueueIterator].xVisible := TRUE;
		qstVisuObject[_iQueueIterator].lrVehicleWeight := GVL_CONST.calrVehicleWeight[meVehicleType];
		miCurrentVehicleLength := GVL_SimulationConfig.gastVehicleVisuParameters[meVehicleType].iVehicleLength;
		miCurrentVehicleWidth  := GVL_SimulationConfig.gastVehicleVisuParameters[meVehicleType].iVehicleWidth;
		miDistanceToPreviousVehicle := GVL_SimulationConfig.gastVehicleVisuParameters[meVehicleType].iDistanceToFrontVehicle;
		qstVisuObject[_iQueueIterator].dwColor := GVL_SimulationConfig.gastVehicleVisuParameters[meVehicleType].dwVehicleColor;
		
																			// 2. Override color IF this vehicle is departing now
																			// Logic applies ONLY for the first element in queue (index 1 or LOWER_BOUND)
		IF _iQueueIterator = LOWER_BOUND(_aVehiclesQueueOnLane, 1) THEN			

			IF _tonDepartureCycleTimer.IN THEN									// Check if departure timer is active
				
																			// Check if we are in the "gap" phase (end of departure cycle)
																			// (Elapsed time > Total time - Gap time)
				IF _tonDepartureCycleTimer.ET > (_tMovementInterval_DepartureTime - instParams.tTrafficGapTimeAtDeparture) THEN
					
																			// "Gap" Phase: Vehicle almost disappeared
					qstVisuObject[_iQueueIterator].dwColor := GVL_SimulationConfig.gdwVehicleColor_FinishingDeparture; // LightGray
				ELSE
																			// "Active Departure" Phase: Vehicle moving across line
					qstVisuObject[_iQueueIterator].dwColor := GVL_SimulationConfig.gdwVehicleColor_Departing; // Gray
				END_IF;

				miFirstVehicleDepartureDistance := REAL_TO_INT(miCurrentVehicleLength*(TIME_TO_REAL(_tonDepartureCycleTimer.ET)/TIME_TO_REAL(_tonDepartureCycleTimer.PT)));
				miCurrentVehicleLength := miCurrentVehicleLength - miFirstVehicleDepartureDistance;
			END_IF;
		END_IF;
			

		IF instLaneVisuConfig.xIsVertical THEN								// 3. Write dimensions (considering orientation)
			qstVisuObject[_iQueueIterator].iGraphicObjectWidth := miCurrentVehicleWidth;
			qstVisuObject[_iQueueIterator].iGraphicObjectHeight := miCurrentVehicleLength;
		ELSE
			qstVisuObject[_iQueueIterator].iGraphicObjectWidth := miCurrentVehicleLength;
			qstVisuObject[_iQueueIterator].iGraphicObjectHeight := miCurrentVehicleWidth;
		END_IF;

		IF instLaneVisuConfig.xIsVertical = FALSE THEN 				
																			// --- HORIZONTAL LANE ---
																				// 1. Centering on Y (Across lane). So the vehicle stands exactly in the center of the lane
				qstVisuObject[_iQueueIterator].iY := miStopY - (miCurrentVehicleWidth / 2);
				
																				// 2. Dimensions for Relative Movement
				qstVisuObject[_iQueueIterator].iGraphicObjectWidth  := miCurrentVehicleLength;
				qstVisuObject[_iQueueIterator].iGraphicObjectHeight := miCurrentVehicleWidth;
		

				IF instLaneVisuConfig.iVectorX = -1 THEN 						// 3. Calculation of X (Along lane)
																					// Moving RIGHT (->), queue grows LEFT (<-)
																					// Formula: X = StopLine - AlreadyOccupied - MyLength
					qstVisuObject[_iQueueIterator].iX := miStopX - miAccumulatedQueueLength - miCurrentVehicleLength;
					
				ELSE 
																					// Moving LEFT (<-), queue grows RIGHT (->)
																					// Formula: X = StopLine + AlreadyOccupied
					qstVisuObject[_iQueueIterator].iX := miStopX + miAccumulatedQueueLength;
				END_IF
		
			ELSE 
			
																				// --- VERTICAL LANE ---
																					// 1. Centering on X (Across lane)
				qstVisuObject[_iQueueIterator].iX := miStopX - (miCurrentVehicleWidth / 2);
		
																					// 2. Dimensions (Swap, since it's vertical)
				qstVisuObject[_iQueueIterator].iGraphicObjectWidth  := miCurrentVehicleWidth;
				qstVisuObject[_iQueueIterator].iGraphicObjectHeight 	:= miCurrentVehicleLength;
		
																					// 3. Calculation of Y (Along lane)
				IF instLaneVisuConfig.iVectorY = -1 THEN
																							// Moving DOWN (v), queue grows UP (^)
																							// Formula: Y = StopLine - AlreadyOccupied - MyLength
					qstVisuObject[_iQueueIterator].iY := miStopY - miAccumulatedQueueLength - miCurrentVehicleLength;
					
				ELSE
																							// Moving UP (^), queue grows DOWN (v)
																							// Formula: Y = StopLine + AlreadyOccupied
					qstVisuObject[_iQueueIterator].iY := miStopY + miAccumulatedQueueLength;
				END_IF
			END_IF		
																					// 4. Shift for the next one (+5 pixels gap)
		miAccumulatedQueueLength := miAccumulatedQueueLength + miCurrentVehicleLength + miDistanceToPreviousVehicle;     

	END_IF
	
END_FOR