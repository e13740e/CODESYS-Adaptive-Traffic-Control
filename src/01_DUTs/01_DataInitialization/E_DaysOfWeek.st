
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_DaysOfWeek *)
(* Device/PLC Logic/Application/01_DUTs/01_DataInitialization *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_DaysOfWeek
	
	PURPOSE:
	Provides named identifiers for the days of the week.
==================================================================== *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_DaysOfWeek :
(
	Sunday := 0,
	Monday := 1,
	Tuesday := 2,
	Wednesday := 3,
	Thursday := 4,
	Friday := 5,
	Saturday := 6
);
END_TYPE