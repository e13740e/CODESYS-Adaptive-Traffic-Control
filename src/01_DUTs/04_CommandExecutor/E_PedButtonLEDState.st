
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_PedButtonLEDState *)
(* Device/PLC Logic/Application/01_DUTs/04_CommandExecutor *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_PedButtonLEDState
	
	PURPOSE:
	Defines the set of all possible logical states for the LED indicator
	on the pedestrian crossing request button.
	
	APPLICATION:
	Used to control the visual feedback for the pedestrian. The block
	(FB_PedestrianButtonGroup) outputs a value of this type, which at
	a higher program level is converted into a physical signal to
	control the LED.
==================================================================== *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_PedButtonLEDState :
(
	Off,		// LED is off. Default state when there is no active crossing request.
	Solid,		// LED is permanently on (solid light). Informs pedestrians that a request for this crossing has already been activated (but not by this button).
	Blinking	// LED is blinking. Informs the pedestrian that their specific press was registered and the request is pending execution.
);
END_TYPE