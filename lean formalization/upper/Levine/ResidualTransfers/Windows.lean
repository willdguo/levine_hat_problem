import Levine.BookPairCoreMachine
import Levine.BookPairProjectedBatch
import Levine.Quotient.CensusBoolean

/-! Check each interval in a separate declaration so the kernel can release
the packed arithmetic for that interval before starting the next one. -/
namespace Levine.BookPair.ResidualTransfers

open Lean Elab Command

private def certify (engine : Name) (result base ledger : Ident)
    (n axis step count : NumLit) : CommandElabM Unit := do
  let batch := mkIdent (engine ++ `batch)
  let window := mkIdent (engine ++ `window)
  let grow := mkIdent (engine ++ `grow)
  let zero := mkIdent (result.getId.appendAfter "_initial")
  elabCommand (← `(private theorem $zero :
      $batch $n $axis $base $ledger $step 0 0 = true := rfl))
  let mut prior := zero
  for j in [:count.getNat] do
    let index := Syntax.mkNumLit (toString j)
    let nextIndex := Syntax.mkNumLit (toString (j+1))
    let test := mkIdent (result.getId.appendAfter s!"_window{j}")
    let doneName := mkIdent (result.getId.appendAfter s!"_through{j}")
    elabCommand (← `(private theorem $test :
        $window $n $axis $base $ledger $step $index = true := by kernel_check_true))
    elabCommand (← `(private theorem $doneName :
        $batch $n $axis $base $ledger $step 0 $nextIndex = true :=
      $grow $prior $test))
    prior := doneName
  elabCommand (← `(theorem $result :
      $batch $n $axis $base $ledger $step 0 $count = true := $prior))

elab "check_price_windows " result:ident " (" n:num ", " axis:num ", " base:ident ", " ledger:ident ") " step:num count:num : command =>
  certify `Levine.BookPair.Machine result base ledger n axis step count

elab "check_projected_windows " result:ident " (" n:num ", " axis:num ", " base:ident ", " ledger:ident ") " step:num count:num : command =>
  certify `Levine.BookPair.Projected result base ledger n axis step count

end Levine.BookPair.ResidualTransfers
