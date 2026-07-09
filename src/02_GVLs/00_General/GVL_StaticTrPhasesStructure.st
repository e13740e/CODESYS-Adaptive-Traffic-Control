
(* ============================================================ *)
(* POU/FB/DUT/GVL: GVL_StaticTrPhasesStructure *)
(* Device/PLC Logic/Application/02_GVLs/00_General *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: GVL_StaticTrPhasesStructure
	
	PURPOSE:
	Defines the fundamental configuration of the intersection by establishing 
	a hard link between each static traffic phase and the specific traffic 
	lanes it controls.
	
	This GVL acts as a "map" or "directory" for the entire system. Any 
	functional block that needs to know which lanes belong to a particular 
	phase references the data from this list.
==================================================================== *)
{attribute 'qualified_only'}
VAR_GLOBAL
	gastStaticTrPhases : ARRAY[E_StaticTrafficPhase.F1..E_StaticTrafficPhase.F4] OF ST_StaticTrPhaseConfig :=
		[
			(aeLanes := [E_TrafficLane.Nr2, E_TrafficLane.Nr4]),		// Phase F1: lanes Nr2 (straight on DK22) and Nr4 (straight/right on DK22).
			(aeLanes := [E_TrafficLane.Nr3, E_TrafficLane.Nr5]),		// Phase F2: lanes Nr3 (left from DK22) and Nr5 (left from DK22).
			(aeLanes := [E_TrafficLane.Nr7, E_TrafficLane.Nr9]),		// Phase F3: lanes Nr7 (straight on DK25) and Nr9 (straight/right on DK25).
			(aeLanes := [E_TrafficLane.Nr8, E_TrafficLane.Nr10])		// Phase F4: lanes Nr8 (left from DK25) and Nr10 (left from DK25).
		];

	gaeAdaptiveTrPhases: ARRAY[E_AdaptiveTrafficPhase.F2_3..E_AdaptiveTrafficPhase.F4_1] OF E_TrafficLane :=	
		[
			E_TrafficLane.Nr6,		// Phase F2_3: lane Nr6.
			E_TrafficLane.Nr1		// Phase F4_1: lane Nr1.
		];
END_VAR