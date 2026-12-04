import Levine.ResidualTransfers.Windows

/-! Large ledgers split across modules. Each batch retains its absolute
starting index, so concatenation covers the same numerical tickets. -/
namespace Levine.BookPair

theorem Machine.append_batch {n : Nat} {axis : Fin 3} {base : Int} {ledger : PriceSearch.PriceLedger}
    {step start a b : Nat} (left : batch n axis base ledger step start a = true)
    (right : batch n axis base ledger step (start+a) b = true) :
    batch n axis base ledger step start (a+b) = true := by
  induction b with
  | zero => exact left
  | succ b ih =>
    obtain ⟨prior, last⟩ := Bool.and_eq_true_iff.mp right
    apply Bool.and_eq_true_iff.mpr
    exact ⟨ih prior, by simpa only [Nat.add_assoc] using last⟩

theorem Projected.append_batch {n : Nat} {axis : Fin 3} {base : Int} {ledger : PriceSearch.PriceLedger}
    {step start a b : Nat} (left : batch n axis base ledger step start a = true)
    (right : batch n axis base ledger step (start+a) b = true) :
    batch n axis base ledger step start (a+b) = true := by
  induction b with
  | zero => exact left
  | succ b ih =>
    obtain ⟨prior, last⟩ := Bool.and_eq_true_iff.mp right
    apply Bool.and_eq_true_iff.mpr
    exact ⟨ih prior, by simpa only [Nat.add_assoc] using last⟩

namespace ResidualTransfers

open Lean Elab Command

/-- Check the same bounded windows as the single-file command, retaining
their offset in the original ledger. -/
elab "check_ledger_range " result:ident " (" engine:ident ", " n:num ", " axis:num ", "
    base:ident ", " ledger:ident ") " step:num start:num count:num : command => do
  let name := `Levine.BookPair ++ engine.getId
  let batch := mkIdent (name ++ `batch)
  let window := mkIdent (name ++ `window)
  let grow := mkIdent (name ++ `grow)
  let zero := mkIdent (result.getId.appendAfter "_initial")
  elabCommand (← `(private theorem $zero :
      $batch $n $axis $base $ledger $step $start 0 = true := rfl))
  let mut prior := zero
  for j in [:count.getNat] do
    let k := Syntax.mkNumLit (toString (start.getNat+j))
    let c := Syntax.mkNumLit (toString (j+1))
    let ok := mkIdent (result.getId.appendAfter s!"_window{j}")
    let acc := mkIdent (result.getId.appendAfter s!"_through{j}")
    elabCommand (← `(private theorem $ok :
      $window $n $axis $base $ledger $step $k = true := by kernel_check_true))
    elabCommand (← `(private theorem $acc :
      $batch $n $axis $base $ledger $step $start $c = true := $grow $prior $ok))
    prior := acc
  elabCommand (← `(theorem $result :
    $batch $n $axis $base $ledger $step $start $count = true := $prior))

end ResidualTransfers
end Levine.BookPair
