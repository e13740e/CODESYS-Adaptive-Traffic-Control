
(* ============================================================ *)
(* POU/FB/DUT/GVL: F_Exp10 *)
(* Device/PLC Logic/Application/03_POUs/0_FUNCTION *)
(* ============================================================ *)
(* Calculates the power of 10 for a given exponent. *)
(* F_Exp10(X) = e^(X * ln(10)) *)
FUNCTION F_Exp10 : LREAL
VAR_INPUT
	inlrX : LREAL; // Input exponent value, unitless.
END_VAR

(*
	Calculation Strategy:
	Uses the natural exponential function EXP and the constant ln(10) ≈ 2.30258509299405
	to compute 10^X. This is an optimal workaround for the missing 10^X operator.
*)

(* --- Implementation F_Exp10 --- *)
F_Exp10 := EXP(inlrX * 2.30258509299405); // Compute the exponential result.

(*
	Technical Passport:
	Pure Math Function. No internal state, no side effects.
*)
