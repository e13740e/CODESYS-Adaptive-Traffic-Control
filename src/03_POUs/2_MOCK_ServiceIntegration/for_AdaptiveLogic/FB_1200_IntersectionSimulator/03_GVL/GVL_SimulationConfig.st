
(* ============================================================ *)
(* POU/FB/DUT/GVL: GVL_SimulationConfig *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/03_GVL *)
(* ============================================================ *)
(* =================================================================
   GVL_SimulationConfig

   PURPOSE:
   Global variable list containing configuration for
   the isolated simulation subsystem.
   ================================================================= *)
{attribute 'qualified_only'}
VAR_GLOBAL
    gstParameters : ST_SimulatorConfig := (    // Instance of the configuration structure. Initialize it with default values.
		aiCameraCorrectnessChance			:= [95, 95, 95, 95,95, 95, 95, 95],
        iSelfTestPassChance					:= 95,
        alrRefObjectReferenceWeight			:= [1.0, 0.5, 1.0, 2.0, 3.0, 2.0, 1.0, 3.0]
    );
	
	gstLaneTrafficParameters : ARRAY [E_TrafficLane.Nr1..E_TrafficLane.Nr10] OF ST_LaneTrafficParams := 
    [
        GVL_SimulationConstants.cstLaneTrafficParameters,
		GVL_SimulationConstants.cstLaneTrafficParameters,
		GVL_SimulationConstants.cstLaneTrafficParameters,
		GVL_SimulationConstants.cstLaneTrafficParameters,
		GVL_SimulationConstants.cstLaneTrafficParameters,
		GVL_SimulationConstants.cstLaneTrafficParameters,
		GVL_SimulationConstants.cstLaneTrafficParameters,
		GVL_SimulationConstants.cstLaneTrafficParameters,
		GVL_SimulationConstants.cstLaneTrafficParameters,
		GVL_SimulationConstants.cstLaneTrafficParameters
    ];
	
	gastLaneVisuConfig : ARRAY [E_TrafficLane.Nr1..E_TrafficLane.Nr10] OF ST_VisuLaneConfig := [

		// Stop line
// iStopLineX Starting point X
// iStopLineY Starting point Y

		// Queue direction vectors (where the tail grows)
// iVectorX Horizontally: +1 (right),  -1 (left),	0 (no movement on X)
// iVectorY Vertically:   +1 (down),   -1 (up),		0 (no movement on Y)

// xIsVertical Object orientation (for picture selection: 0 = Horizontal, 1 = Vertical)

		(iStopLineX	:= 520,	iStopLineY := 650,	iVectorX := -1, iVectorY := 0,	xIsVertical	:= FALSE ),
		(iStopLineX	:= 520,	iStopLineY := 600,	iVectorX := -1, iVectorY := 0,	xIsVertical	:= FALSE ),
		(iStopLineX	:= 520,	iStopLineY := 550,	iVectorX := -1, iVectorY := 0,	xIsVertical	:= FALSE ),
		(iStopLineX	:= 875,	iStopLineY := 500,	iVectorX := 1, iVectorY	:= 0,	xIsVertical	:= FALSE ),
		(iStopLineX	:= 875,	iStopLineY := 550,	iVectorX := 1, iVectorY	:= 0,	xIsVertical	:= FALSE ),
		(iStopLineX	:= 600,	iStopLineY := 420,	iVectorX := 0, iVectorY	:= -1,	xIsVertical	:= TRUE ),
		(iStopLineX	:= 650,	iStopLineY := 420,	iVectorX := 0, iVectorY	:= -1,	xIsVertical	:= TRUE ),
		(iStopLineX	:= 700,	iStopLineY := 420,	iVectorX := 0, iVectorY	:= -1,	xIsVertical	:= TRUE ),
		(iStopLineX	:= 750,	iStopLineY := 730,	iVectorX := 0, iVectorY	:= 1,	xIsVertical	:= TRUE ),
		(iStopLineX	:= 700,	iStopLineY := 730,	iVectorX := 0, iVectorY	:= 1,	xIsVertical	:= TRUE )
	]; 
	
	gastObjectsVisualizationOnLanes : ARRAY [E_TrafficLane.Nr1..E_TrafficLane.Nr10] OF T_astObjectsParamsForDynamicVisu_ST;
	
	gastVehicleVisuParameters : ARRAY [E_VehicleType._01_Motorcycle..E_VehicleType._05_RoadTrain] OF ST_VisuVehicleParams :=
	[
		(iVehicleLength := 30,  iVehicleWidth  := 15, iDistanceToFrontVehicle  := 20, dwVehicleColor := 16#FF87CEEB),
		(iVehicleLength := 70,  iVehicleWidth  := 30, iDistanceToFrontVehicle  := 30, dwVehicleColor := 16#FF4682B4),
		(iVehicleLength := 170, iVehicleWidth  := 35, iDistanceToFrontVehicle  := 45, dwVehicleColor := 16#FF3CB371),
		(iVehicleLength := 235, iVehicleWidth  := 35, iDistanceToFrontVehicle  := 50, dwVehicleColor := 16#FFDAA520),
		(iVehicleLength := 270, iVehicleWidth  := 35, iDistanceToFrontVehicle  := 55, dwVehicleColor := 16#FFCD5C5C)
	];	
	
	gdwVehicleColor_Departing			: DWORD := 16#FF808080; // Gray
	gdwVehicleColor_FinishingDeparture	: DWORD := 16#FFD3D3D3; // LightGray
	
	geCurrentVisuLane : E_TrafficLane := E_TrafficLane.Nr1;	
	

    gxSimulationLoggingOn : BOOL := TRUE;    // Global switch to enable/disable simulation logging.
END_VAR