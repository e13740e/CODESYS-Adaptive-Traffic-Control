
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_ValidationStates *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/03_Validation *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_ValidationStates
	
	PURPOSE:
	Enumeration representing the fundamental result states of any validation process.
	
	Provides a standardized three-state logic (Neutral, Successful, Error) used 
	throughout the telemetry and settings management systems to indicate whether 
	a specific parameter or group of parameters meets the required criteria.
==================================================================== *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_ValidationStates :
(
	Neutral		:= 0,
	Successful	:= 1,
	Error		:= 2
);
END_TYPE