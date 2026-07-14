
(* ============================================================ *)
(* POU/FB/DUT/GVL: F_LrealModIsZero *)
(* Device/PLC Logic/Application/03_POUs/0_FUNCTION *)
(* ============================================================ *)
(* Checks if the modulo of two LREAL numbers is effectively zero. *)
(* F_LrealModIsZero(IN, DIVI) = (IN mod DIVI) == 0 *)
FUNCTION F_LrealModIsZero : BOOL
VAR_INPUT
	inlrValue   : LREAL; // The dividend.
	inlrDivisor : LREAL; // The divisor.
END_VAR

(*
	Calculation Strategy:
	Combines F_LrealMod and F_LrealIsZero to safely determine if 
	one floating point number is evenly divisible by another.
*)

(* --- Implementation F_LrealModIsZero --- *)
F_LrealModIsZero := F_LrealIsZero(
						inlrValue := F_LrealMod(
										inlrValue   := inlrValue,
										inlrDivisor := inlrDivisor)	);

(*
	Technical Passport:
	Pure Math Function. Wraps modulo and zero-equivalence check.
*)