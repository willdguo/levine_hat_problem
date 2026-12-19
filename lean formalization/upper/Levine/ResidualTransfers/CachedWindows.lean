import Levine.BookPairProjectedCache
import Levine.ResidualTransfers.WindowRanges

/-! Each declaration checks one or several windows of numeric tickets.
The accumulated theorem still has the original Projected.batch type. -/
namespace Levine.BookPair.ResidualTransfers
open Lean Elab Command PriceSearch

def packageWindows (n : Nat) (axis : Fin 3) (base : Int) (L : PriceLedger)
    (step start count : Nat) :=
  (List.range count).all (fun j => Projected.Cached.scan n axis base L step (start + j))

theorem batch_of_package {n : Nat} {axis : Fin 3} {base : Int} {L : PriceLedger}
    {step start count : Nat} (ok : packageWindows n axis base L step start count = true) :
    Projected.batch n axis base L step start count = true := by
  induction count with
  | zero => rfl
  | succ i ih =>
    rw [packageWindows, List.range_succ, List.all_append, Bool.and_eq_true] at ok
    apply Projected.grow (ih ok.1)
    exact Projected.Cached.window_of_scan (by simpa only [List.all_cons, List.all_nil, Bool.and_true] using ok.2)

theorem grow_cached {n : Nat} {axis : Fin 3} {base : Int} {L : PriceLedger}
    {step start count : Nat} (used : Nat) (previous : Projected.batch n axis base L step start count = true)
    (scan : packageWindows n axis base L step (start + count) used = true) :
    Projected.batch n axis base L step start (count + used) = true :=
  Projected.append_batch previous (batch_of_package scan)

elab "check_cached_range " result:ident " (" n:num ", " axis:num ", " base:ident ", "
    ledger:ident ") " step:num start:num count:num : command => do
  let zero := mkIdent (result.getId.appendAfter "_initial")
  elabCommand (← `(private theorem $zero :
      Projected.batch $n $axis $base $ledger $step $start 0 = true := rfl))
  let mut prior := zero
  let group := if step.getNat > 16 then 1 else if n.getNat ≤ 9 then 4 else if n.getNat = 10 then 2 else 1
  for i in [:(count.getNat + group - 1) / group] do
    let j := i * group
    let use := min group (count.getNat - j)
    let width := Syntax.mkNumLit (toString use)
    let c := Syntax.mkNumLit (toString (j + use))
    let next := mkIdent (result.getId.appendAfter s!"_through{j}")
    elabCommand (← `(private theorem $next :
      Projected.batch $n $axis $base $ledger $step $start $c = true :=
        grow_cached $width $prior (by kernel_check_true)))
    prior := next
  elabCommand (← `(theorem $result :
    Projected.batch $n $axis $base $ledger $step $start $count = true := $prior))

end Levine.BookPair.ResidualTransfers
