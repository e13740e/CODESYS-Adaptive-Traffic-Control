
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_SettingsManagerStates *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/03_Validation *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_SettingsManagerStates
	
	PURPOSE:
	Enumeration defining the internal state machine phases for the SettingsManager.
	
	It tracks the lifecycle of user edits in the HMI: from Idle, to detecting
	inactivity after a change, handling validation or save errors, and confirming
	when changes are successfully saved or cancelled. This ensures robust data
	entry and prevents invalid settings from reaching the main controller logic.
==================================================================== *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_SettingsManagerStates :
(
	Idle					:= 0,
	InactivityAfterChange	:= 1,
	ValidationSaveError		:= 2,
	ChangesCancelled		:= 3,
	ChangesSaved			:= 4
);
END_TYPE