import Levine.LowSignedBracketMachine
import Levine.LowSignedWeightMachine
import Levine.Quotient.CensusBoolean

/-! Compute proposed lower, upper and width tables for a cut at elaboration
time. Each emitted bracket proves the 16,384 character inequalities by
kernel reduction. -/
namespace Levine.RankFiveSigned

open Lean Elab Command
open LowSigned

private def populations : Array Nat := Id.run do
  let mut counts := #[0]
  for j in [1:32768] do
    counts := counts.push (counts[j/2]! + j%2)
  return counts

private def signedWords : Array (Array Nat) := Id.run do
  let characters := (Array.range 16).map simplex
  return (Array.range 1024).map fun z => characters.map (orientation z ^^^ ·)

private def record (planes : Array Nat) (z v : Nat) : Array Nat := Id.run do
  let mut result := planes
  for bit in [:4] do
    if v.testBit bit then result := result.modify bit (· ||| (1 <<< z))
  return result

private def bounds (cut : Nat) : Array Nat × Array Nat × Array Nat := Id.run do
  let mut lows := Array.replicate 4 0
  let mut highs := Array.replicate 4 0
  let mut widths := Array.replicate 4 0
  for z in [:1024] do
    let mut lo := 15
    let mut hi := 0
    for w in signedWords[z]! do
      let n := populations[cut &&& w]!
      lo := min lo n
      hi := max hi n
    lows := record lows z lo
    highs := record highs z hi
    widths := record widths z (hi-lo)
  return (lows, highs, widths)

private def tableSyntax (xs : Array Nat) : CommandElabM (TSyntax `term) := do
  let values := xs.map fun x => Syntax.mkNumLit (toString x)
  `([$values:num,*])

elab "rank_five_brackets " result:ident " [" cuts:num,* "]" : command => do
  let mut entries := #[]
  for cut in cuts.getElems do
    let key := cut.getNat
    let nm := mkIdent (result.getId.appendAfter s!"_cut{key}")
    let (lo, hi, width) := bounds key
    let l ← tableSyntax lo
    let h ← tableSyntax hi
    let w ← tableSyntax width
    elabCommand (← `(private def $nm : Sheets.Bracket :=
      ⟨$cut, $l, $h, $w, by kernel_check_true⟩))
    entries := entries.push nm
  elabCommand (← `(def $result : Array Sheets.Bracket := #[$entries:ident,*]))

end Levine.RankFiveSigned
