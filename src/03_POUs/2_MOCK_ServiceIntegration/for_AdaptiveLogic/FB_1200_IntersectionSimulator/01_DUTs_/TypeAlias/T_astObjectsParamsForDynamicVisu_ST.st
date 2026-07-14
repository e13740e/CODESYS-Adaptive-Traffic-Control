
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_astObjectsParamsForDynamicVisu_ST *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/01_DUTs_/TypeAlias *)
(* ============================================================ *)
TYPE T_astObjectsParamsForDynamicVisu_ST :
	ARRAY [GVL_SimulationConstants.ciFirstObjectIndex .. GVL_SimulationConstants.ciMaxObjectsCount] OF ST_VisuObjekt;
END_TYPE