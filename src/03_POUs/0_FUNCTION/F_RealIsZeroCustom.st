
(* ============================================================ *)
(* POU/FB/DUT/GVL: F_RealIsZeroCustom *)
(* Device/PLC Logic/Application/03_POUs/0_FUNCTION *)
(* ============================================================ *)
(* Checks if a REAL number is effectively zero within a predefined epsilon. *)
(* F_RealIsZeroCustom(IN, EPSILON) = |IN| < EPSILON *)
FUNCTION F_RealIsZeroCustom : BOOL
VAR_INPUT
    inrValue 	: REAL; // The input value to check for zero equivalence.
	inrEpsilon 	: REAL; // Tolerance margin provided by the caller.
END_VAR

(*
	Calculation Strategy:
	Due to floating-point representation limits, direct equality (== 0.0) is unsafe.
	Checks if the absolute value is strictly less than the provided epsilon threshold.
*)

(* --- Implementation F_RealIsZeroCustom --- *)
F_RealIsZeroCustom := ABS(inrValue) < inrEpsilon; // Evaluate proximity to zero.

(*
	Technical Passport:
	Pure Math Function. Prevents floating-point equality bugs.
*)