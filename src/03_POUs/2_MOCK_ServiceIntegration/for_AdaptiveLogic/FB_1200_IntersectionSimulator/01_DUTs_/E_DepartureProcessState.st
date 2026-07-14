
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_DepartureProcessState *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/01_DUTs_ *)
(* ============================================================ *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_DepartureProcessState :
(
	WAITING := 0,
	DEPARTURE_IN_PROGRESS := 1
);
END_TYPE