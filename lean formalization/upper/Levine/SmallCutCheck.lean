import Levine.SmallCutWords
import Levine.SmallCutWeightTable

/-! A list of short cuts gives two bounds. In the full space every cut
on the list contributes its weight. In codimension one the cuts on
which the separating functional vanishes contribute. Binary masks test
all possible values of that functional on the generators at once. -/
namespace Levine.SmallCutBound

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus RankSeven GradientMask SmallCutWords Finset
open SpaceCensus.Packed
open scoped Classical BigOperators
set_option maxHeartbeats 1600000

def characterMask (x : Code) : ℕ :=
  (List.ofFn fun j : Fin 11 => if x.val.testBit j.val then highMask j.val else 0).foldr (· ^^^ ·) 0

def votes (b : Basis) (x : Code) : ℕ := SmallCutWeight.weight (word b x)

def tables (b : Basis) (xs : List Code) : List ℕ :=
  GradientPacked.total (xs.flatMap fun x => List.replicate (votes b x) [fullMask ^^^ characterMask x])

def test (b : Basis) (xs : List Code) (half full : ℕ) : Bool :=
  let masks := xs.map (word b)
  decide masks.Nodup && masks.all (fun m => decide (m < 32768)) &&
    decide (full ≤ (xs.map (votes b)).sum) && (below (tables b xs) half == 0)

end Levine.SmallCutBound
