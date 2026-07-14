
(* ============================================================ *)
(* POU/FB/DUT/GVL: F_LrealIsZero *)
(* Device/PLC Logic/Application/03_POUs/0_FUNCTION *)
(* ============================================================ *)
(* Checks if an LREAL number is effectively zero within a predefined epsilon. *)
(* F_LrealIsZero(IN) = |IN| < EPSILON *)
FUNCTION F_LrealIsZero : BOOL
VAR_INPUT
    inlrValue : LREAL; // The input value to check for zero equivalence.
END_VAR
VAR CONSTANT
    clrEpsilon : LREAL := 1.0E-12; // Tolerance margin (one trillionth).
END_VAR

(*
	Calculation Strategy:
	Due to floating-point representation limits, direct equality (== 0.0) is unsafe.
	Instead, it checks if the absolute value is strictly less than an epsilon threshold.
*)

(* --- Implementation F_LrealIsZero --- *)
F_LrealIsZero := ABS(inlrValue) < clrEpsilon; // Evaluate proximity to zero.

(*
	Technical Passport:
	Pure Math Function. Prevents floating-point equality bugs.
*)