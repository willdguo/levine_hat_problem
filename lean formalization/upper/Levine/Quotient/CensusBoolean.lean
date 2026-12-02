import Lean.Elab.Tactic

/-! Each arithmetic shard proves closed goals of the form `test = true`.
The proof term for such a goal can be `Eq.refl true`. Checking its type
in the kernel evaluates `test`. Supplying this term directly avoids
running the same large reduction again in the tactic elaborator. -/

open Lean Elab Tactic Meta

elab "kernel_check_true" : tactic => do
  let goal ← getMainGoal
  let target ← goal.getType
  unless target.isAppOfArity ``Eq 3 && target.appArg!.isConstOf ``Bool.true do
    throwError "expected a Boolean equality with right side true"
  goal.assign (← mkEqRefl (mkConst ``Bool.true))
  replaceMainGoal []
