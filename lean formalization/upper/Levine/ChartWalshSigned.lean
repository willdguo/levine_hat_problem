import Levine.ChartWalshPolar
import Levine.LocalDoublePolarSum
import Levine.MarkedCutTests

/-! At a resolved lift there are two ways to use a parity conflict.
A contradiction rules out the graph. A conflict with a nonzero target
forces a loss on some cut, which can suffice to exclude a high score. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot

open Anchor CutSpace QuotientBridge PhysicalCutMasks LocalDoubleCut.Polar

inductive Evidence (r : ℕ) where
  | impossible (w : Obstruction r)
  | loss (groups : List (LocalDoubleCut.Polar.Group r))

variable {r k : ℕ}

def Evidence.test (k m : ℕ) : Evidence r → Bool
  | impossible w => w.test k m
  | loss gs => paid k m gs

def signedCheck (k : ℕ) (xs : Array (Evidence r)) (a m : ℕ) :=
  xs[a]?.any (Evidence.test k m)

theorem signed_safe (patterns : Patterns r) (xs : Array (Evidence r)) :
    Spaces.Safe r k (signedCheck k xs) := by
  intro n i j _ _ chart rank a m rep ok f high
  unfold signedCheck at ok
  cases e : xs[a]? with
  | none => simp [e] at ok
  | some w =>
    rw [e] at ok
    cases w with
    | impossible z => exact (z.excludes patterns rep chart rank ok).elim
    | loss gs =>
      exact (LocalDoubleCut.Polar.rejects patterns MarkedCutTable.all_words
        rep chart rank gs ok high).elim

end Levine.ChartWalshPrice.Adaptive.Pivot
