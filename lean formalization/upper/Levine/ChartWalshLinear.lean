import Levine.ChartWalshCompact
import Levine.LocalDoublePolarLinear

/-! The low bit of a hint chooses a cut-space test. The second test
can charge losses across several linearly related cuts using one
linear section for the entire physical space. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot

open LocalDoubleCut.Polar

def Spaces.alternate (u v : ℕ → ℕ → Bool) (a m : ℕ) :=
  if a % 2 = 0 then u (a/2) m else v (a/2) m

theorem Spaces.Safe.alternate {r k : ℕ} {u v : ℕ → ℕ → Bool}
    (hu : Spaces.Safe r k u) (hv : Spaces.Safe r k v) :
    Spaces.Safe r k (Spaces.alternate u v) := by
  intro n i j distinct odd chart dim a m rep ok
  unfold Spaces.alternate at ok
  split at ok
  · exact hu i j distinct odd chart dim _ m rep ok
  · exact hv i j distinct odd chart dim _ m rep ok

variable {r k : ℕ}

def linearCheck (k : ℕ) (xs : Array (List (LinearGroup r))) (a m : ℕ) :=
  xs[a]?.any (linearPaid k m)

theorem linear_safe (patterns : Patterns r) (xs : Array (List (LinearGroup r))) :
    Spaces.Safe r k (linearCheck k xs) := by
  intro n i j _ _ chart rank a m rep ok f high
  unfold linearCheck at ok
  cases e : xs[a]? with
  | none => simp [e] at ok
  | some gs =>
    rw [e] at ok
    exact (linearRejects patterns MarkedCutTable.all_words rep chart rank gs ok high).elim

end Levine.ChartWalshPrice.Adaptive.Pivot
