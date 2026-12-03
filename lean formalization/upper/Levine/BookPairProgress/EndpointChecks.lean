import Levine.BookPairPriceSlotChecks
import Levine.Quotient.CensusBoolean

/-! Closed endpoint checks are split by slot, pair row, and tail window.
Each resulting proof is checked by kernel reduction before it is used
to assemble the exhaustive search certificate. -/

namespace Levine.BookPair.PriceChecks

open Lean Elab Command
open PriceSearch

private def certifySearch (result ledger ranks : Ident) (knownRoot : Option Ident) : CommandElabM Unit := do
  let mut slots := #[]
  let mut pairs := #[]
  let mut tails := #[]
  for i in [:16] do
    let k := Syntax.mkNumLit (toString i)
    if i < 8 then
      let slot := mkIdent (result.getId.appendAfter s!"_slot{i}")
      let pair := mkIdent (result.getId.appendAfter s!"_pair{i}")
      elabCommand (← `(private theorem $slot :
          (($ledger).sortedSlot $ranks $k && ($ledger).coveredSlot $ranks $k) = true := by
        kernel_check_true))
      elabCommand (← `(private theorem $pair :
          (List.finRange 8).all (($ledger).rawTestPair $ranks $k) = true := by
        kernel_check_true))
      slots := slots.push slot
      pairs := pairs.push pair
    let tail := mkIdent (result.getId.appendAfter s!"_tail{i}")
    elabCommand (← `(private theorem $tail : ($ledger).tailWindow $k = true := by
      kernel_check_true))
    tails := tails.push tail
  let header := mkIdent (result.getId.appendAfter "_header")
  elabCommand (← `(private theorem $header : ($ledger).searchHeader $ranks = true :=
    PriceLedger.header_of_parts $ledger $ranks
      (PriceLedger.eight (p := fun u => ($ledger).sortedSlot $ranks u && ($ledger).coveredSlot $ranks u) $slots:ident*)
      (PriceLedger.eight (p := fun u => (List.finRange 8).all (($ledger).rawTestPair $ranks u)) $pairs:ident*)
      (PriceLedger.sixteen (p := ($ledger).tailWindow) $tails:ident*)))
  let root ← match knownRoot with
    | some h => pure h
    | none => do
      let h := mkIdent (result.getId.appendAfter "_root")
      elabCommand (← `(private theorem $h :
          ($ledger).rawCheck $ranks 8 ($ledger).count [] (List.finRange 8) 0 = true := by
        kernel_check_true))
      pure h
  elabCommand (← `(theorem $result : ($ledger).Certificate :=
    PriceLedger.certificate_search $ledger $ranks $header $root))

elab "check_book_search " result:ident " (" ledger:ident "," ranks:ident ")" : command =>
  certifySearch result ledger ranks none

elab "check_book_search_with " result:ident " (" ledger:ident "," ranks:ident "," root:ident ")" : command =>
  certifySearch result ledger ranks (some root)

end Levine.BookPair.PriceChecks
