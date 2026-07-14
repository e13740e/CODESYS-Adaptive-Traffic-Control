
(* ============================================================ *)
(* POU/FB/DUT/GVL: GVL_SimulationConstants *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/03_GVL *)
(* ============================================================ *)
{attribute 'qualified_only'}
VAR_GLOBAL CONSTANT
    cstLaneTrafficParameters			: ST_LaneTrafficParams := (    // Settings template for one lane
		eLoadProfile					:= E_LoadProfile.MANUAL,
        iVehicleArrivalChance 			:= 50,
		eCompositionProfile				:= E_TrafficCompositionProfile.MANUAL,
		aiVehicleTypesArrivalChances	:= [5, 60, 15, 15, 5],
		eMode_TrafficGapTime_Empty		:= E_ConfigurationMode.DEFAULT,
        stTrafficGapTime_Empty			:= ( tMin := T#2S, tMax := T#5S ),
		eMode_MaxLaneTrafficWeight		:= E_ConfigurationMode.DEFAULT,
        lrMaxLaneTrafficWeight 			:= 20.0,
		eMode_VehicleTypesArrivalTime	:= E_ConfigurationMode.DEFAULT,      
        atVehicleTypesArrivalTime		:= [T#0S, T#1.2S, T#1.5S, T#2.2S, T#2.65S, T#2.9S],
        xGreenIsOn       				:= FALSE,
		eMode_VehicleTypesDepartureTime	:= E_ConfigurationMode.DEFAULT,
        atVehicleTypesDepartureTime 	:= [T#0S, T#1S,	T#2S, T#4S, T#6S, T#8S],
		eMode_TrafficGapTimeAtDeparture	:= E_ConfigurationMode.DEFAULT,
        tTrafficGapTimeAtDeparture 		:= T#0.5S
    );
	
	ciVehicleArrivalChance : ARRAY [E_LoadProfile.RUSH_HOURS .. E_LoadProfile.NIGHT] OF INT := [90, 75, 50, 10];
	
	calrMaxLaneTrafficWeight : T_alrTrafficLanes_LREAL := [	// maximum traffic weight (PCU) on lane length or at maximum video detection distance 
		12.0,	// 80m.
		12.0,	// 80m.
		12.0,	// 70m.
		12.0,	// 80m.
		8.0,	// 50m.
		8.5,	// 60m.
		12.0,	// 70m.
		5.5,	// 40m.
		12.0,	// 80m.
		12.0	// 80m.
	];	
	
	castCompositionProfiles : ARRAY[E_TrafficCompositionProfile.CITY_CENTER..E_TrafficCompositionProfile.CARS_ONLY] OF T_aiVehicleTypesArrivalChances := [
		[10, 80, 5,  5,  0 ],	// CITY_CENTER
		[5,  60, 15, 15, 5 ],	// CITY_STANDARD
		[2,  30, 30, 30, 8 ],	// INDUSTRIAL_ZONE
		[1,  20, 20, 40, 19],	// HIGHWAY_LOGISTICS
		[5,  95, 0,  0,  0 ]	// CARS_ONLY
	];
	
	ciFirstObjectIndex	: INT := 1;
	ciMaxObjectsCount	: INT := 25;
END_VAR