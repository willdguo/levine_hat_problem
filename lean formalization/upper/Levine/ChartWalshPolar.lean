import Levine.ChartWalshSpaces
import Levine.LocalDoublePolarDual

/-! A parity conflict with all target coefficients zero excludes the
whole cut space. It forces a nonzero pairing with the empty edge set. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot

open Anchor CutSpace QuotientBridge PhysicalCutMasks GradientMask
open SpaceCensus LocalDoubleCut.Polar

structure Obstruction (r : ℕ) where
  size : ℕ
  rows : Fin size → Cells r
  equations : List (Equation size)

variable {r k : ℕ}

def Obstruction.test (w : Obstruction r) (k m : ℕ) :=
  (List.finRange w.size).all (fun a => m.testBit (w.rows a).val) &&
    conflict (fun a => field (r:=r) k (w.rows a)) (dual r k m) (fun _ => 0) w.equations

theorem Obstruction.excludes {m n : ℕ} {i j : Point → Fin n}
    (w : Obstruction r) (patterns : Patterns r) (rep : Represents r k m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (ok : w.test k m = true) : False := by
  obtain ⟨mem, check⟩ := Bool.and_eq_true_iff.mp ok
  have realizing (a : Fin w.size) :
      ∃ X, signBits (field (r:=r) k (w.rows a)) = cutMap i j X := by
    rw [field_read]
    obtain ⟨X, e⟩ := (rep (w.rows a)).mp (List.all_eq_true.mp mem a (List.mem_finRange _))
    exact ⟨X, e.symm⟩
  choose X hX using realizing
  obtain ⟨a, impossible⟩ := LocalDoubleCut.Polar.odd i j _
    (cycle_of_dual patterns rep chart rank) X hX check
  exact impossible (pairing_zero _)

def reject (k : ℕ) (xs : Array (Obstruction r)) (a m : ℕ) :=
  xs[a]?.any (fun w => w.test k m)

theorem reject_safe (patterns : Patterns r) (xs : Array (Obstruction r)) :
    Spaces.Safe r k (reject k xs) := by
  intro n i j _ _ chart rank a m rep ok
  unfold reject at ok
  cases e : xs[a]? with
  | none => simp [e] at ok
  | some w =>
    rw [e] at ok
    exact (w.excludes patterns rep chart rank ok).elim

end Levine.ChartWalshPrice.Adaptive.Pivot
