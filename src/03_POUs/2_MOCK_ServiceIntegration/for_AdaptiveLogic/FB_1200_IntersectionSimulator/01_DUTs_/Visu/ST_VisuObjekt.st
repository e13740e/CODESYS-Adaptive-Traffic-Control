
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_VisuObjekt *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/01_DUTs_/Visu *)
(* ============================================================ *)
TYPE ST_VisuObjekt :
STRUCT
		// On-screen coordinate
	iX	: INT;
	iY	: INT;

	iGraphicObjectWidth		: INT;		// Width (depends on type)
	iGraphicObjectHeight	: INT;		// Height (depends on type)

	dwColor			: DWORD;	// Object color
	lrVehicleWeight	: LREAL;	// Vehicle weight value to be displayed in the object
	xVisible		: BOOL;		// Object visibility

END_STRUCT
END_TYPE