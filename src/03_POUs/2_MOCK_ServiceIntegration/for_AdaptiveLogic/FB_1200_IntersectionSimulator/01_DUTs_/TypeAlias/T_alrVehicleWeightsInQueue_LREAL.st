
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_alrVehicleWeightsInQueue_LREAL *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/01_DUTs_/TypeAlias *)
(* ============================================================ *)
TYPE T_alrVehicleWeightsInQueue_LREAL :
	ARRAY [GVL_SimulationConstants.ciFirstObjectIndex .. GVL_SimulationConstants.ciMaxObjectsCount] OF LREAL;
END_TYPE