import Levine.BookPairPriceProgramCuts
import Levine.Quotient.CensusBoolean

/-! Verify a search tree in postorder. Each row gives the exact search
position and the indices of earlier subtrees it may reuse. The kernel
checks every branch between the named positions. -/
namespace Levine.BookPair.PriceChecks

open Lean Elab Command
open PriceSearch

declare_syntax_cat bookCheckpoint
syntax term " => " "[" num,* "]" : bookCheckpoint

elab "check_book_tree " result:ident " (" ledger:ident "," ranks:ident ")"
    " [" rows:bookCheckpoint,* "]" : command => do
  let mut points : Array Ident := #[]
  let mut proofs : Array Ident := #[]
  for row in rows.getElems do
    let `(bookCheckpoint| $value:term => [$children:num,*]) := row
      | throwUnsupportedSyntax
    let i := points.size
    let point := mkIdent (result.getId.appendAfter s!"_position{i}")
    let proof := mkIdent (result.getId.appendAfter s!"_verified{i}")
    elabCommand (← `(private def $point : SearchPosition := $value))
    if children.getElems.isEmpty then
      elabCommand (← `(private theorem $proof : SearchPosition.Tested $point $ledger $ranks :=
        show PriceLedger.rawCheck $ledger $ranks ($point).fuel ($point).count
          ($point).edges ($point).remaining ($point).spent = true from by kernel_check_true))
    else
      let mut saved ← `(Saved.empty $ledger $ranks)
      for child in children.getElems do
        let j := child.getNat
        let some cp := points[j]? | throwErrorAt child "unknown checkpoint {j}"
        let some hp := proofs[j]? | throwErrorAt child "missing proof for checkpoint {j}"
        saved ← `(Saved.insert $cp $hp $saved)
      let bank := mkIdent (result.getId.appendAfter s!"_children{i}")
      elabCommand (← `(private def $bank : Saved $ledger $ranks := $saved))
      elabCommand (← `(private theorem $proof : SearchPosition.Tested $point $ledger $ranks :=
        Saved.completes $bank $point (by kernel_check_true)))
    points := points.push point
    proofs := proofs.push proof
  let some last := proofs.back? | throwError "expected a root checkpoint"
  elabCommand (← `(theorem $result : SearchPosition.Tested (PriceLedger.rootPosition $ledger) $ledger $ranks := $last))

end Levine.BookPair.PriceChecks
