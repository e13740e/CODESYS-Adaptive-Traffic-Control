
(* ============================================================ *)
(* POU/FB/DUT/GVL: GVL_CONST *)
(* Device/PLC Logic/Application/02_GVLs/01_DataInitialization *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: GVL_CONST
	
	PURPOSE:
	Centralized storage of fundamental, immutable parameters (constants) 
	that define the dimensions and key characteristics of the intersection 
	control system.
	
	Using these named constants instead of "magic numbers" (e.g., 10, 4) 
	throughout the project makes the code more readable, safer, and easier 
	to modify.
==================================================================== *)
{attribute 'qualified_only'}
VAR_GLOBAL CONSTANT

    ciNumTrLanes			: INT := 10;	// Total number of traffic lanes at the intersection subject to regulation.
    ciNumStaticTrPhases		: INT := 4;		// Number of main, static traffic phases in the base cycle.
	ciNumAdaptiveTrPhases	: INT := 2;		// Number of additional, adaptive traffic phases controlling specific lanes.

	ctTrRedYellow			: TIME := T#2S;	// Duration of "Red + Yellow" state, preparing drivers to start moving.
	ctTrYellow				: TIME := T#3S;	// Duration of "Yellow" state, warning drivers of the end of permitted movement.
	
	clrEpsilon 				: LREAL := 0.00001;
	crMinTrUnitWeight		: REAL 	:= 0.5;
	
	ctTIME_ZONE_OFFSET_UTC	: TIME := T#2H;	// Constant for time correction. Makes it readable and easy to change the time zone.
	
	calrVehicleWeight		: T_alrVehicleWeights_LREAL :=
		[
			0.0,	// 0.0 - ABSENT
			0.5,	// 0.5 - Motorcycle
			1.0,	// 1.0 - Passenger Car
			2.0,	// 2.0 - Truck (Solo) / Bus
			3.0,	// 3.0 - Semi-trailer truck / Articulated bus
			4.0		// 4.0 - Road train (Truck + Trailer) / Tractor with trailer
		];

END_VAR