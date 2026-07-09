
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_ChangeDetection *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/02_ChangeDetection *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_ChangeDetection
	
	PURPOSE:
	A top-level wrapper structure that encapsulates all change detection telemetry.
	
	This structure tracks which specific parameters have been modified by the operator 
	in the HMI but not yet saved (the boolean detection states), and pairs them with 
	the corresponding visual representation (widget background colors) to be rendered 
	on the screen. It acts as the primary data exchange interface between the 
	SettingsManager logic and the HMI visualization layer for unsaved edits.
==================================================================== *)
TYPE ST_ChangeDetection :
STRUCT
	stChangeDetectionStates		: ST_ChangeDetectionStates;
	stWidgetBackgroundColors	: ST_WidgetBackgroundColors;
END_STRUCT
END_TYPE