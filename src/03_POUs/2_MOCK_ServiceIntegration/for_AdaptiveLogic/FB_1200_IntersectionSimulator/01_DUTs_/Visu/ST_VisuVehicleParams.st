
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_VisuVehicleParams *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/01_DUTs_/Visu *)
(* ============================================================ *)
TYPE ST_VisuVehicleParams :
STRUCT
	iVehicleLength			: INT;
    iVehicleWidth  			: INT;
	iDistanceToFrontVehicle	: INT;
    dwVehicleColor			: DWORD;
END_STRUCT
END_TYPE