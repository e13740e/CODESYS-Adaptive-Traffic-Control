
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_aeVehicleTypesInQueue_ENUM *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/01_DUTs_/TypeAlias *)
(* ============================================================ *)
TYPE T_aeVehicleTypesInQueue_ENUM :
	ARRAY [GVL_SimulationConstants.ciFirstObjectIndex .. GVL_SimulationConstants.ciMaxObjectsCount] OF E_VehicleType;
END_TYPE