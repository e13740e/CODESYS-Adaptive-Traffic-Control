
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_2000_GlobalModesManager *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_2000_GlobalModesManager *)
(* ============================================================ *)
(* =================================================================
   Functional Block: FB_2000_GlobalModesManager
   
   PURPOSE:
   Determination of a single, priority global operating mode for
   the entire system based on a set of input request flags.
   
   WHY IT EXISTS (ARCHITECTURAL DECISION):
   This block encapsulates the strict hierarchy of system mode
   priorities in one place. This prevents conflicts and makes the mode
   selection logic transparent and easy to change. The rest of the system
   operates with a single final mode, without worrying about the logic
   of its selection.
   ================================================================= *)
FUNCTION_BLOCK FB_2000_GlobalModesManager
VAR_INPUT
    inxEmergency	: BOOL;		// Request flag to activate the emergency mode. Has the highest priority.
    inxManual		: BOOL;		// Request flag to activate the manual/dispatcher mode.
    inxPriority		: BOOL;		// Request flag to activate the priority event mode (e.g., special transport passing).
    inxNight		: BOOL;		// Request flag to activate the night operating mode.
    inxTest			: BOOL;		// Request flag to activate the test mode.
    inxService		: BOOL;		// Request flag to activate the service maintenance mode.
END_VAR
VAR_OUTPUT
    qeGlobalMode	: E_GlobalMode;	// Final, single global operating mode of the system, determined based on the priority hierarchy.
END_VAR

(* --- Implementation FB_2000_GlobalModesManager --- *)
													(* Implementation of the "priority waterfall".
													   WHY IF...ELSIF...ELSE: This structure is perfectly suited for implementing
													   a hierarchy. As soon as one condition (with a higher priority) is met,
													   the remaining conditions (with lower priorities) are not even checked,
													   making the logic efficient and unambiguous. *)
   
IF inxEmergency THEN								// Checking the highest priority - Emergency mode.
    qeGlobalMode := E_GlobalMode.Emergency;
	
ELSIF inxService THEN								// Next in priority - Service mode.
    qeGlobalMode := E_GlobalMode.Service;
	
ELSIF inxPriority THEN								// Next in priority - Priority event.
    qeGlobalMode := E_GlobalMode.Priority;
	
ELSIF inxManual THEN								// Next in priority - Manual control.
    qeGlobalMode := E_GlobalMode.Manual;
	
ELSIF inxTest THEN									// Next in priority - Test mode.
    qeGlobalMode := E_GlobalMode.Test;
	
ELSIF inxNight THEN									// Next in priority - Night mode.
    qeGlobalMode := E_GlobalMode.Night;
	
ELSE
    qeGlobalMode := E_GlobalMode.Normal;			// Default state. If none of the priority modes are activated, the system should operate in its standard, normal mode.
END_IF