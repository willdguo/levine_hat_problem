import Levine.PolarObstruction
import Levine.LocalDoublePolarSum
import Levine.MarkedCutTests

/-! A zero equation count redirects the verifier to a list of signed
losses. Every other record gives an explicit binary contradiction. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot

open LocalDoubleCut.Polar

structure Compact (r : ℕ) where
  codes : Array ℕ
  losses : Array (List (LocalDoubleCut.Polar.Group r))

variable {r k : ℕ}

def Compact.accept (w : Compact r) (k a m : ℕ) :=
  w.codes[a]?.any fun c =>
    if c % 256 = 0 then w.losses[c/256]?.any (paid k m)
    else LocalDoubleCut.Polar.Packed.impossible r k m c

theorem Compact.safe (patterns : Patterns r) (w : Compact r) :
    Spaces.Safe r k (w.accept k) := by
  intro n i j _ _ chart rank a m rep ok f high
  unfold accept at ok
  cases e : w.codes[a]? with
  | none => simp [e] at ok
  | some c =>
    simp only [e, Option.any_some] at ok
    split at ok
    · cases eq : w.losses[c/256]? with
      | none => simp [eq] at ok
      | some gs =>
        rw [eq] at ok
        exact (LocalDoubleCut.Polar.rejects patterns MarkedCutTable.all_words
          rep chart rank gs ok high).elim
    · exact (LocalDoubleCut.Polar.Packed.excludes patterns rep chart rank _ ok).elim

end Levine.ChartWalshPrice.Adaptive.Pivot
