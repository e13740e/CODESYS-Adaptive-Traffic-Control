
(* ============================================================ *)
(* POU/FB/DUT/GVL: F_RealCompareRelative *)
(* Device/PLC Logic/Application/03_POUs/0_FUNCTION *)
(* ============================================================ *)
(* Compares two REAL numbers for approximate equality relative to their scale. *)
(* F_RealCompareRelative(X, Y, N) = |X - Y| < 10^(floor(log10(|X|)) - N + 1) *)
FUNCTION F_RealCompareRelative : BOOL
VAR_INPUT
	inrX : REAL; // The first value to compare.
	inrY : REAL; // The second value to compare.
	iniN : INT;  // Number of significant digits to check for equality.
END_VAR
VAR
	_rThreshold : REAL; // The calculated threshold for equality check.
END_VAR

(*
	Calculation Strategy:
	Instead of a fixed epsilon, it calculates a dynamic threshold based on the magnitude 
	of X and the requested number of significant digits N.
*)

(* --- Implementation F_RealCompareRelative --- *)
_rThreshold := ABS(inrX);
IF _rThreshold > 0.0 THEN
	_rThreshold := LREAL_TO_REAL(F_Exp10(inlrX := REAL_TO_LREAL(INT_TO_REAL(FLOOR(LOG(_rThreshold))) - INT_TO_REAL(iniN) + 1.0))); // Dynamic epsilon
ELSE
	_rThreshold := LREAL_TO_REAL(F_Exp10(inlrX := REAL_TO_LREAL(_rThreshold))); // Fallback
END_IF;

F_RealCompareRelative := ABS(inrX - inrY) < _rThreshold;

(*
	Technical Passport:
	Pure Math Function. Implements relative floating-point comparison.
*)