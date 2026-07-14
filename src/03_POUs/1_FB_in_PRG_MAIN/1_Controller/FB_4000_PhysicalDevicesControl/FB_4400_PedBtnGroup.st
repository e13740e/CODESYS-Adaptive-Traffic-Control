
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_4400_PedBtnGroup *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_4000_PhysicalDevicesControl *)
(* ============================================================ *)
(*==========================================================================
	Functional Block: FB_4400_PedBtnGroup
	
	PURPOSE:
	Encapsulates the complete logic of user interaction for ONE
	pedestrian crossing. Processes signals from physical buttons,
	generates a call request and controls visual and sound indication.
	
	WHY IT EXISTS (ARCHITECTURAL DECISION):
	This block is a low-level "driver" for a group of buttons. It
	abstracts the complex logic of processing multiple buttons and indicators,
	providing the upper level with a simple "Request/Reset" interface.
	Using the crossing ID as an input parameter allows one
	block to control the indication for any crossing.
==========================================================================*)
FUNCTION_BLOCK FB_4400_PedBtnGroup
VAR_INPUT
    inaxPedBtnPressed				: T_axPedButtonGroupAtCrossing_BOOL;	// Array of "raw" states of physical buttons for one crossing.
    inxResetBtnGroupRequests		: BOOL;									// Impulse command to reset all internal states and requests of this group.
    inxTick_1Hz500ms				: BOOL;									// External clock signal to implement the indicator flashing effect.
    ineGlobalMode					: E_GlobalMode;							// Global mode.
END_VAR
VAR_OUTPUT
    qxPedRequestActivated			: BOOL;									// Flag signaling the presence of an active, latched request from this group of buttons.
    qxImpPedBtnPressSound			: BOOL;									// Impulse command to play a sound signal confirming the FIRST button press.
END_VAR
VAR_IN_OUT
															// Reference to the array storing logical states of all LED indicators of the crossing buttons.
    ioaePedBtnsLEDState				: T_aeLEDPedButtonsAtCrossing_ENUM;
END_VAR
VAR
    _artrPedBtnPressTrigger			: T_artrPedButtonGroupAtCrossing_R_TRIG; // Array of triggers for reliable registration of a one-time press event for each button.
    _axBtnWasPressedFlashing		: T_axPedButtonGroupAtCrossing_BOOL;	// Internal "memory" that records which buttons exactly were pressed to implement the flashing logic.
    _bxCrossingPedRequestActivated	: BOOL;									// Internal flag-latch storing the general "request activated" state for the whole group.
	_ePedBtn						: E_PedestrianButton;					// Iterator for sequentially processing all buttons within one crossing.
END_VAR

(* --- Implementation FB_4400_PedBtnGroup --- *)
															// --- Step 0: Initialization ---
qxImpPedBtnPressSound := FALSE;								// Reset the output impulse at the beginning of each cycle.											

IF inxResetBtnGroupRequests OR ineGlobalMode = E_GlobalMode.Emergency THEN	// --- Step 1: Reset logic ---
    _bxCrossingPedRequestActivated := FALSE;				// Reset has the highest priority. If a reset command arrived (because the request is fulfilled)
															// or an emergency occurred, all internal states must be immediately returned to the initial state.															
															
    FOR _ePedBtn := E_PedestrianButton.PK_1 TO E_PedestrianButton.PK_6 DO	// Clear the memory of which buttons were pressed.
		_axBtnWasPressedFlashing[_ePedBtn] := FALSE;
	END_FOR
END_IF

															// --- Step 2: Button presses processing ---													
IF NOT (ineGlobalMode = E_GlobalMode.Emergency) THEN		// "IF NOT inxAvariinyiRezymOn": New user requests must be ignored during an emergency.
    FOR _ePedBtn := E_PedestrianButton.PK_1 TO E_PedestrianButton.PK_6 DO
		
															
        _artrPedBtnPressTrigger[_ePedBtn](CLK := inaxPedBtnPressed[_ePedBtn]);	// Convert the continuous press signal into a one-time event.
        IF _artrPedBtnPressTrigger[_ePedBtn].Q THEN			
													
															
            IF NOT _bxCrossingPedRequestActivated THEN		// Generate a sound signal only for the FIRST press in a series.
				qxImpPedBtnPressSound := TRUE;				// This prevents sound generation with every subsequent press when the request is already active, making the interface less "noisy".
			END_IF
													
            _bxCrossingPedRequestActivated := TRUE;			// Latch the general request state for the entire group.
            _axBtnWasPressedFlashing[_ePedBtn] := TRUE;		// Remember which button exactly was pressed, to control blinking.
        END_IF
    END_FOR
END_IF
															// --- Step 3: Outputs update ---														
qxPedRequestActivated := _bxCrossingPedRequestActivated;	// Translate the internal state to the public output.

FOR _ePedBtn := E_PedestrianButton.PK_1 TO E_PedestrianButton.PK_6 DO	// Control the LED states by writing to our "row" of the shared array. Universal logic working for all 6 buttons.
    IF NOT _bxCrossingPedRequestActivated THEN		
															
        ioaePedBtnsLEDState[_ePedBtn] := E_PedButtonLEDState.Off;	// If there is no request, all LEDs are off.
    ELSE
												
        IF _axBtnWasPressedFlashing[_ePedBtn] THEN			// If there is a request, determine whether the LED should blink or be solid.															
            ioaePedBtnsLEDState[_ePedBtn] := E_PedButtonLEDState.Blinking;	// This button was pressed - its LED blinks.
        ELSE															
            ioaePedBtnsLEDState[_ePedBtn] := E_PedButtonLEDState.Solid;		// This button was not pressed, but the request is active - its LED is solid.
        END_IF
    END_IF
END_FOR