
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_WidgetBackgroundColor *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/02_ChangeDetection *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_WidgetBackgroundColor
	
	PURPOSE:
	Enumeration defining the specific semantic background colors for HMI widgets based on 
	their current interaction and validation state.
	
	This is part of the telemetry feedback loop. It translates high-level state logic 
	(e.g., waiting, modified, validated, error) into specific color codes (DWORD) that 
	the visualization engine uses to highlight input fields, providing immediate visual 
	cues to the operator regarding unsaved or invalid changes.
==================================================================== *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_WidgetBackgroundColor :
(
	WaitingWithoutActivity	:= 0,
	InactivityAfterChange	:= 1,
	SuccessfulValidation	:= 2,
	ValidationError			:= 3
);
END_TYPE