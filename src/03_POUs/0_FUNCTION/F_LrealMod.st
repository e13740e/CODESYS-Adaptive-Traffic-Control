
(* ============================================================ *)
(* POU/FB/DUT/GVL: F_LrealMod *)
(* Device/PLC Logic/Application/03_POUs/0_FUNCTION *)
(* ============================================================ *)
(* Calculates the modulo (remainder) of floating-point division. *)
(* F_LrealMod(IN, DIVI) = IN mod DIVI *)
FUNCTION F_LrealMod : LREAL
VAR_INPUT
	inlrValue   : LREAL; // The dividend.
	inlrDivisor : LREAL; // The divisor.
END_VAR

(*
	Calculation Strategy:
	Computes floating point modulo using the formula: IN - floor(IN/DIVI) * DIVI.
	Protects against division by zero by returning 0.0.
*)

(* --- Implementation F_LrealMod --- *)
IF inlrDivisor = 0.0 THEN
	F_LrealMod := 0.0; // Prevent division by zero
ELSE
	F_LrealMod := inlrValue - LINT_TO_LREAL(F_LrealFloor(inlrX := inlrValue / inlrDivisor)) * inlrDivisor; // Standard modulo equation
END_IF;

(*
	Technical Passport:
	Pure Math Function. Uses F_LrealFloor for correct mathematical modulo.
*)