
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_VisuLaneConfig *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/01_DUTs_/Visu *)
(* ============================================================ *)
TYPE ST_VisuLaneConfig :
STRUCT
						// Stop line
	iStopLineX	: INT;	// Starting point X
	iStopLineY	: INT;	// Starting point Y

						// Queue direction vectors (where the tail grows)
	iVectorX 	: INT;	// Horizontally:	+1 (right),	-1 (left),	0 (no movement on X)
	iVectorY	: INT;	// Vertically:		+1 (down),	-1 (up),	0 (no movement on Y)
	
	xIsVertical	: BOOL;	// Object orientation (for picture selection: 0 = Horizontal, 1 = Vertical)

END_STRUCT
END_TYPE