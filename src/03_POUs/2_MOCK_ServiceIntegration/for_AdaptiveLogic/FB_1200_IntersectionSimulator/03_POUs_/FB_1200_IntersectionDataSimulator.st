
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_1200_IntersectionDataSimulator *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/03_POUs_ *)
(* ============================================================ *)
(* ====================================================================
	POU/FB: FB_1200_IntersectionDataSimulator
	
	PURPOSE:
	Main simulation block for generating intersection traffic data.
	Simulates vehicle presence on induction loops and camera weights.
==================================================================== *)
FUNCTION_BLOCK FB_1200_IntersectionDataSimulator
VAR_OUTPUT
	qstIntersectionStateDataReport	: ST_CrossingStateReport; (* Simulated: Intersection state data report received externally *)
	qiVehiclesCountOnLane			: T_aiTrafficLanes_INT;
END_VAR
VAR
	_fbDataLogger								: FB_1230_DataLogger;	// Logger for debugging the Simulator.
    _afbLaneTrafficPresenceAndWeightSimulator	: ARRAY[E_TrafficLane.Nr1..E_TrafficLane.Nr10] OF FB_1210_LaneTrafficPresenceAndWeightSimulator; // Internal array of lane simulator blocks; this allows compact management of many objects in a loop.
    _afbCameraSelfTestAndFailureSimulator		: ARRAY[E_ReferenceObject.Nr1..E_ReferenceObject.Nr8] OF FB_1220_CameraSelfTestAndFailureSimulator;// Internal array of camera simulator blocks.
    _fbBoolRandomGenerator						: FB_1211_BoolRandomGenerator;                    // Internal instance for simulating self-tests.

									(* Intermediate variables left solely to demonstrate simulator operation results *)
    _axInductionLoopsVehiclePresent		: T_axTrafficLanes_BOOL;			// Array of induction loop states (vehicle present on lane?: TRUE/FALSE) 
    _alrLaneQueuesWeights				: T_alrTrafficLanes_LREAL;			// Array of queue weight values on lanes.
    _alrRefObjectsWeights				: T_alrTestReferenceObjects_LREAL;	// Array of simulated reference object weight data.
    _xCameraSelfTestOK					: BOOL;								// Result of the video surveillance system self-test.

	_eLaneIter							: E_TrafficLane;
	_eRefObjectIter						: E_ReferenceObject; 					
    _xInitialized						: BOOL;		// Utility flag ensuring initialization logic executes only once.
    _uliMasterSeed						: ULINT;	// "Master seed" ensuring uniqueness of each program launch.

	_lwTempForBitOpsWithMasterSeed		: LWORD;	// Temporary variable for bitwise operations.
    _dwTimestamp						: DWORD;	// Variable for getting result from the system time function (Unix-timestamp).
    _dwForErrorResultFromSysTimeRtcGet	: DWORD;	// Variable for getting error/status code from the system time function.
	_xInitialization					: BOOL := FALSE;
END_VAR

(* --- Implementation FB_1200_IntersectionDataSimulator --- *)
IF NOT _xInitialized THEN												// Initialization of the "master seed" (remains unchanged)			
	_dwTimestamp := SysTimeRtcGet(pResult := _dwForErrorResultFromSysTimeRtcGet);	// 1. Get 32-bit time.
	_lwTempForBitOpsWithMasterSeed := DWORD_TO_LWORD(_dwTimestamp);					// 2. Convert to LWORD for bitwise operations.																						
	_lwTempForBitOpsWithMasterSeed :=												// 3. "Smear" bits: shift left by 32 positions and XOR with the original.
		SHL(_lwTempForBitOpsWithMasterSeed, 32) XOR _lwTempForBitOpsWithMasterSeed;		// Example: if time was 0xABCDEF12, the result is 0xABCDEF12ABCDEF12.
	_uliMasterSeed := LWORD_TO_ULINT(_lwTempForBitOpsWithMasterSeed);				// 4. Now that we have a quality 64-bit set, convert it to our numeric type.
    _xInitialized := TRUE;
END_IF;

IF NOT _xInitialization THEN											// Convert the load profile to a specific probability percentage.
	FOR _eLaneIter := E_TrafficLane.Nr1 TO E_TrafficLane.Nr10 DO			// Read settings from GVL, not from VAR_INPUT.
		GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].lrMaxLaneTrafficWeight := GVL_SimulationConstants.calrMaxLaneTrafficWeight[_eLaneIter];
	END_FOR	
_xInitialization := TRUE;
END_IF


FOR _eLaneIter := E_TrafficLane.Nr1 TO E_TrafficLane.Nr10 DO			// Process each of the 10 lanes.
		
	CASE GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].eLoadProfile OF // <--- CHANGED
		E_LoadProfile.RUSH_HOURS:	GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].iVehicleArrivalChance := GVL_SimulationConstants.ciVehicleArrivalChance[E_LoadProfile.RUSH_HOURS];
		E_LoadProfile.NORMAL:  		GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].iVehicleArrivalChance := GVL_SimulationConstants.ciVehicleArrivalChance[E_LoadProfile.NORMAL];
		E_LoadProfile.LOW:			GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].iVehicleArrivalChance := GVL_SimulationConstants.ciVehicleArrivalChance[E_LoadProfile.LOW];
		E_LoadProfile.NIGHT:		GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].iVehicleArrivalChance := GVL_SimulationConstants.ciVehicleArrivalChance[E_LoadProfile.NIGHT];
		E_LoadProfile.MANUAL:		;
	END_CASE;
	
	CASE GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].eCompositionProfile OF // <--- CHANGED
		E_TrafficCompositionProfile.CITY_CENTER: 		GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].aiVehicleTypesArrivalChances := GVL_SimulationConstants.castCompositionProfiles[E_TrafficCompositionProfile.CITY_CENTER];
		E_TrafficCompositionProfile.CITY_STANDARD:  	GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].aiVehicleTypesArrivalChances := GVL_SimulationConstants.castCompositionProfiles[E_TrafficCompositionProfile.CITY_STANDARD];
		E_TrafficCompositionProfile.INDUSTRIAL_ZONE:  GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].aiVehicleTypesArrivalChances := GVL_SimulationConstants.castCompositionProfiles[E_TrafficCompositionProfile.INDUSTRIAL_ZONE];
		E_TrafficCompositionProfile.HIGHWAY_LOGISTICS:  GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].aiVehicleTypesArrivalChances := GVL_SimulationConstants.castCompositionProfiles[E_TrafficCompositionProfile.HIGHWAY_LOGISTICS];
		E_TrafficCompositionProfile.CARS_ONLY:	GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].aiVehicleTypesArrivalChances := GVL_SimulationConstants.castCompositionProfiles[E_TrafficCompositionProfile.CARS_ONLY];
		E_TrafficCompositionProfile.MANUAL:		;
	END_CASE;
	
	CASE GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].eMode_TrafficGapTime_Empty OF // <--- CHANGED
		E_ConfigurationMode.DEFAULT: GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].stTrafficGapTime_Empty := GVL_SimulationConstants.cstLaneTrafficParameters.stTrafficGapTime_Empty;
		E_ConfigurationMode.MANUAL:		;
	END_CASE;
	
	CASE GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].eMode_MaxLaneTrafficWeight OF // <--- CHANGED
		E_ConfigurationMode.DEFAULT: GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].lrMaxLaneTrafficWeight := GVL_SimulationConstants.calrMaxLaneTrafficWeight[_eLaneIter];
		E_ConfigurationMode.MANUAL:		;
	END_CASE;
	
	CASE GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].eMode_VehicleTypesArrivalTime OF // <--- CHANGED
		E_ConfigurationMode.DEFAULT: GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].atVehicleTypesArrivalTime := GVL_SimulationConstants.cstLaneTrafficParameters.atVehicleTypesArrivalTime;
		E_ConfigurationMode.MANUAL:		;
	END_CASE;
	
	CASE GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].eMode_VehicleTypesDepartureTime OF // <--- CHANGED
		E_ConfigurationMode.DEFAULT: GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].atVehicleTypesDepartureTime := GVL_SimulationConstants.cstLaneTrafficParameters.atVehicleTypesDepartureTime;
		E_ConfigurationMode.MANUAL:		;
	END_CASE;
	
	CASE GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].eMode_TrafficGapTimeAtDeparture OF // <--- CHANGED
		E_ConfigurationMode.DEFAULT: GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter].tTrafficGapTimeAtDeparture := GVL_SimulationConstants.cstLaneTrafficParameters.tTrafficGapTimeAtDeparture;
		E_ConfigurationMode.MANUAL:		;
	END_CASE;

    _afbLaneTrafficPresenceAndWeightSimulator[_eLaneIter](
		inuliInitialSeed 				:= _uliMasterSeed + (1333773179 * INT_TO_ULINT(_eLaneIter)),
		instParams						:= GVL_SimulationConfig.gstLaneTrafficParameters[_eLaneIter],
		instLaneVisuConfig				:= GVL_SimulationConfig.gastLaneVisuConfig[_eLaneIter],
		qxVehiclePresentOnInductionLoop	=> _axInductionLoopsVehiclePresent[_eLaneIter],
    	qlrQueueTrafficWeightOnLane		=> _alrLaneQueuesWeights[_eLaneIter],
		qiVehiclesCountOnLane			=> qiVehiclesCountOnLane[_eLaneIter],
		qstVisuObject					=> GVL_SimulationConfig.gastObjectsVisualizationOnLanes[_eLaneIter]	);
		
END_FOR;
			
FOR _eRefObjectIter := E_ReferenceObject.Nr1 TO E_ReferenceObject.Nr8 DO	(* Simulating reference object weight data *)
    _afbCameraSelfTestAndFailureSimulator[_eRefObjectIter](
        inlrRefObjectReferenceWeightValue			:= GVL_SimulationConfig.gstParameters.alrRefObjectReferenceWeight[_eRefObjectIter], // <--- CHANGED
        iniCameraCorrectOperationChancePercentage	:= GVL_SimulationConfig.gstParameters.aiCameraCorrectnessChance[_eRefObjectIter], // <--- CHANGED
		inuliInitialSeed							:= _uliMasterSeed + (13739798 * INT_TO_ULINT(_eRefObjectIter)),		
		qlrMeasuredRefObjectWeight => _alrRefObjectsWeights[_eRefObjectIter]    );		
END_FOR;

_fbBoolRandomGenerator(														(* Simulating video surveillance system self-test *)
    iniPercentageChanceForTRUE	:= GVL_SimulationConfig.gstParameters.iSelfTestPassChance,
    inuliInitialSeed			:= _uliMasterSeed * 37,
	qxGeneratedResult_BOOL		=> _xCameraSelfTestOK	);

_fbDataLogger(																(* Logging the simulator *) 
    inxLoggerOn                 	:= GVL_SimulationConfig.gxSimulationLoggingOn, // <--- Read from GVL
    insSimulatorLoggingDataFileName	:= '$$PlcLogic$$/_Simulation_Logger_.csv',
    inaxInductionLoopVehiclePresent	:= _axInductionLoopsVehiclePresent,
    inalrLaneQueueTrafficWeight		:= _alrLaneQueuesWeights,
    inalrRefObjectWeight			:= _alrRefObjectsWeights,
    inxVideoSurveillanceSelfTestOK	:= _xCameraSelfTestOK	);
	
		(* Filling the external report with data. Left solely for demonstrating the MOCK module *)
qstIntersectionStateDataReport.axInductiveLoopsCarOnLane	:= _axInductionLoopsVehiclePresent;
qstIntersectionStateDataReport.alrTrafficLaneQueueWeights	:= _alrLaneQueuesWeights;
qstIntersectionStateDataReport.alrReferenceObjectWeights	:= _alrRefObjectsWeights;
qstIntersectionStateDataReport.xCameraSelfTestOK			:= _xCameraSelfTestOK; 