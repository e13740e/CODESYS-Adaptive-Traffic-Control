
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_LaneTrafficParams *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/01_DUTs_ *)
(* ============================================================ *)
TYPE ST_LaneTrafficParams :
STRUCT
	
	eLoadProfile					: E_LoadProfile;
	iVehicleArrivalChance			: INT;  								// Chance of vehicle arrival (any)

	eCompositionProfile				: E_TrafficCompositionProfile;
	aiVehicleTypesArrivalChances	: T_aiVehicleTypesArrivalChances;

	eMode_TrafficGapTime_Empty		: E_ConfigurationMode;
	stTrafficGapTime_Empty			: ST_TrafficGapTime_Empty;

	eMode_MaxLaneTrafficWeight		: E_ConfigurationMode;
	lrMaxLaneTrafficWeight			: LREAL;								// Conditional maximum traffic weight that fits within the camera's visible area of the lane

	eMode_VehicleTypesArrivalTime	: E_ConfigurationMode;
	atVehicleTypesArrivalTime		: T_atTimeForVehicleTypes;
	
	xGreenIsOn						: BOOL;
	
	eMode_VehicleTypesDepartureTime	: E_ConfigurationMode;
	atVehicleTypesDepartureTime		: T_atTimeForVehicleTypes;
	
	eMode_TrafficGapTimeAtDeparture	: E_ConfigurationMode;
	tTrafficGapTimeAtDeparture		: TIME;	

END_STRUCT
END_TYPE