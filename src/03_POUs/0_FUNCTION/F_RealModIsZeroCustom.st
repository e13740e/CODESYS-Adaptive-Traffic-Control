
(* ============================================================ *)
(* POU/FB/DUT/GVL: F_RealModIsZeroCustom *)
(* Device/PLC Logic/Application/03_POUs/0_FUNCTION *)
(* ============================================================ *)
(* Checks if the modulo of two REAL numbers is effectively zero within a custom epsilon. *)
(* F_RealModIsZeroCustom(IN, DIVI, EPSILON) = (IN mod DIVI) == 0 *)
FUNCTION F_RealModIsZeroCustom : BOOL
VAR_INPUT
	inrValue 	: REAL; // The dividend.
	inrDivisor 	: REAL; // The divisor.
	inrEpsilon 	: REAL; // Tolerance margin provided by the caller.
END_VAR

(*
	Calculation Strategy:
	Combines F_LrealMod and F_RealIsZeroCustom. It converts REAL to LREAL for the 
	modulo calculation to maintain precision, then evaluates against the custom epsilon.
*)

(* --- Implementation F_RealModIsZeroCustom --- *)
F_RealModIsZeroCustom := F_RealIsZeroCustom(
							inrValue := LREAL_TO_REAL(F_LrealMod(
														inlrValue	:= REAL_TO_LREAL(inrValue), 
														inlrDivisor	:= REAL_TO_LREAL(inrDivisor))), 
														inrEpsilon	:= inrEpsilon);
														
(*
	Technical Passport:
	Pure Math Function. Wraps modulo and zero-equivalence check with a custom epsilon.
*)