
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_TrafficGapTime_Empty *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/01_DUTs_ *)
(* ============================================================ *)
TYPE ST_TrafficGapTime_Empty :
STRUCT
	tMin	: TIME	:= T#2S;
	tMax	: TIME	:= T#5S;
END_STRUCT
END_TYPE