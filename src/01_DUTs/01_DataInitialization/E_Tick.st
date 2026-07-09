
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_Tick *)
(* Device/PLC Logic/Application/01_DUTs/01_DataInitialization *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_Tick
	
	PURPOSE:
	Provides named identifiers for standard tick (clock pulse) frequencies.
==================================================================== *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_Tick :
(
	_1Hz500ms,
    _2Hz250ms,
	_5Hz100ms,
	_10Hz50ms
);
END_TYPE