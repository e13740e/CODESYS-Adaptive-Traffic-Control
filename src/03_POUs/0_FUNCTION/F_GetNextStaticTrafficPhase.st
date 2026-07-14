
(* ============================================================ *)
(* POU/FB/DUT/GVL: F_GetNextStaticTrafficPhase *)
(* Device/PLC Logic/Application/03_POUs/0_FUNCTION *)
(* ============================================================ *)
(* Determines the next sequential static traffic phase in the base cycle. *)
(* Cycle: F1 -> F2 -> F3 -> F4 -> F1 *)
FUNCTION F_GetNextStaticTrafficPhase : E_StaticTrafficPhase
VAR_INPUT
	ineCurrentPhase : E_StaticTrafficPhase; // The current active static traffic phase.
END_VAR

(*
	Calculation Strategy:
	Uses a CASE statement to map the current phase to its logical successor.
	If the input is invalid or out of bounds, defaults to F1 for safety.
*)

(* --- Implementation F_GetNextStaticTrafficPhase --- *)
CASE ineCurrentPhase OF
    E_StaticTrafficPhase.F1: F_GetNextStaticTrafficPhase := E_StaticTrafficPhase.F2; // Next is F2
    E_StaticTrafficPhase.F2: F_GetNextStaticTrafficPhase := E_StaticTrafficPhase.F3; // Next is F3
    E_StaticTrafficPhase.F3: F_GetNextStaticTrafficPhase := E_StaticTrafficPhase.F4; // Next is F4
    E_StaticTrafficPhase.F4: F_GetNextStaticTrafficPhase := E_StaticTrafficPhase.F1; // Next is F1
ELSE
    F_GetNextStaticTrafficPhase := E_StaticTrafficPhase.F1; // Fallback for safety
END_CASE

(*
	Technical Passport:
	Pure mapping function. Determines phase sequence.
*)