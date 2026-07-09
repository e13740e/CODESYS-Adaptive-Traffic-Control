
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_aaxPhysTrafficLightsOnLanes_BOOL *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/TrafficLanes/Phys *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_aaxPhysTrafficLightsOnLanes_BOOL
	
	PURPOSE:
	Alias for a 2D array representing the physical state (BOOL) of traffic lights across all lanes.
==================================================================== *)
TYPE T_aaxPhysTrafficLightsOnLanes_BOOL :
	ARRAY [E_TrafficLane.Nr1..E_TrafficLane.Nr10] OF ARRAY [E_PhysTrafficLightsInLane.Nr1..E_PhysTrafficLightsInLane.Nr2] OF BOOL;
END_TYPE