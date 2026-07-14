
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_TrafficCompositionProfile *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/01_DUTs_ *)
(* ============================================================ *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_TrafficCompositionProfile :
	(
		CITY_CENTER			:=0,	// Mostly cars, minimum trucks
		CITY_STANDARD		:=1,	// Balanced city traffic
		INDUSTRIAL_ZONE		:=2,	// Many trucks and semi-trucks
		HIGHWAY_LOGISTICS	:=3,	// Very many semi-trucks (transit)
		CARS_ONLY			:=4,	// Only cars (e.g., left lane or center)
		MANUAL				:=5		// Manual configuration
	);
END_TYPE