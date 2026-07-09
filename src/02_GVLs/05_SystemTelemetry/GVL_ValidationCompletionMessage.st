
(* ============================================================ *)
(* POU/FB/DUT/GVL: GVL_ValidationCompletionMessage *)
(* Device/PLC Logic/Application/02_GVLs/05_SystemTelemetry *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: GVL_ValidationCompletionMessage
	
	PURPOSE:
	Global configuration list defining the textual messages displayed to the 
	operator during the validation process.
	
	This acts as the localized string dictionary for the Settings Manager, 
	providing specific prompts for idle states, unsaved changes, successful 
	saves, and validation errors. These strings are bound directly to the HMI 
	notification banners.
==================================================================== *)
{attribute 'qualified_only'}
VAR_GLOBAL
	
	gasSingleField	: T_asValidationMessages_STRING :=
		['', 'Validation successful.', 'Validation FAILED. The value is outside the allowed parameters.'];
	
	gasGeneral		: T_asValidationMessages_STRING :=
		['', 'All changes have been validated and saved successfully.', 'Validation FAILED. Changes were not saved. Please correct the invalid entries.'];
	
	gasForTimings : ARRAY [E_SettingsManagerStates.Idle..E_SettingsManagerStates.ChangesSaved] OF STRING(255) :=
		[
			'',
			'Unsaved changes detected. Press "Save Changes" to apply or "Reset Changes" to discard. Changes will be automatically discarded due to inactivity.',
			'Validation Failed. Please correct the highlighted entries and press "Save Changes". Otherwise, all changes will be automatically discarded.',
			'Changes have been reset.',
			'All changes have been validated and saved successfully.'
    	];
END_VAR