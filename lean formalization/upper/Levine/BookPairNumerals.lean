import Lean

/-! Materialize a closed natural number or integer as a numeral. The
geometric theorems verify any materialized witness in the kernel. -/
open Lean Meta Elab Term

private def naturalValue (e : Expr) : TermElabM Nat := do
  let v ← withTransparency .all <| whnf (←instantiateMVars e)
  let some n ← getNatValue? v | throwError "The closed expression did not reduce to a natural numeral"
  return n

elab "book_nat% " x:term : term => do
  let e ← elabTermEnsuringType x (mkConst ``Nat)
  synthesizeSyntheticMVarsNoPostponing
  return mkNatLit (←naturalValue e)

elab "book_int% " x:term : term => do
  let e ← elabTermEnsuringType x (mkConst ``Int)
  synthesizeSyntheticMVarsNoPostponing
  let v ← withTransparency .all <| whnf (←instantiateMVars e)
  if v.isAppOfArity ``Int.ofNat 1 then
    return mkIntLit (Int.ofNat (←naturalValue v.appArg!))
  if v.isAppOfArity ``Int.negSucc 1 then
    return mkIntLit (Int.negSucc (←naturalValue v.appArg!))
  throwError "The closed expression did not reduce to an integer numeral"
