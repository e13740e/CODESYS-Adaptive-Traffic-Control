
(* ============================================================ *)
(* POU/FB/DUT/GVL: GVL_ColorPalette *)
(* Device/PLC Logic/Application/02_GVLs/05_SystemTelemetry *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: GVL_ColorPalette
	
	PURPOSE:
	Global configuration list defining the standard color palette for the HMI.
	
	This GVL centralizes all the color codes used for visual feedback 
	(e.g., indicating unsaved changes, validation errors, or successful saves). 
	By keeping all DWORD color values here, the UI remains consistent and 
	easy to theme or update.
==================================================================== *)
{attribute 'qualified_only'}
VAR_GLOBAL
    g_adwChangeStatePalette : ARRAY[E_WidgetBackgroundColor.WaitingWithoutActivity..E_WidgetBackgroundColor.ValidationError] OF DWORD :=
	[
		16#FF464646,	// Color for WaitingWithoutActivity (light gray)
        16#FFFFFF00,	// Color for InactivityAfterChange (light yellow)
        16#FF90EE90,	// Color for SuccessfulValidation (light green) 
        16#FFFF8080		// Color for ValidationError (light red)
    ];
	
	gdwGray		: DWORD := 16#FF464646; // Gray (50% transparency)
	gdwYellow	: DWORD := 16#FFFFFF00; // Yellow (50% transparency)
	gdwOrange	: DWORD := 16#20FF8C00; // Orange (50% transparency)
	gdwRed		: DWORD := 16#FFFF8080; // Red (50% transparency)
	gdwGreen	: DWORD := 16#FF90EE90; // Green (50% transparency)
	gdwBlue		: DWORD := 16#4000BFFF; // Blue (Deep Sky Blue)
	gdwWhite	: DWORD := 16#20FFFFFF; // White (50% transparency)
END_VAR