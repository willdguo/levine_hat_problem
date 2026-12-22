import Levine.ChartWalshMixedCached
import Levine.ChartWalshIntervals

/-! A Boolean structural equality test for the supplied spectra.
Its reflection theorem permits kernel-only checks in independent intervals. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot.Mixed.Cached

open Quotient

def tableEq : (d : ℕ) → Table d → Table d → Bool
  | 0, a, b => (show ℤ from a) == (show ℤ from b)
  | d+1, a, b => tableEq d a.1 b.1 && tableEq d a.2 b.2

theorem tableEq_sound (d : ℕ) (a b : Table d) (h : tableEq d a b = true) : a = b := by
  induction d with
  | zero =>
    change ((show ℤ from a) == (show ℤ from b)) = true at h
    exact (beq_iff_eq.mp h : (show ℤ from a) = (show ℤ from b))
  | succ d ih =>
    change (tableEq d a.1 b.1 && tableEq d a.2 b.2) = true at h
    have parts := Bool.and_eq_true_iff.mp h
    exact Prod.ext (ih _ _ parts.1) (ih _ _ parts.2)

def atEq (d : ℕ) (xs ys : List (Table d)) (i : ℕ) : Bool :=
  match xs[i]?, ys[i]? with
  | some a, some b => tableEq d a b
  | none, none => true
  | _, _ => false

theorem atEq_sound (d : ℕ) (xs ys : List (Table d)) (i : ℕ)
    (h : atEq d xs ys i = true) : xs[i]? = ys[i]? := by
  unfold atEq at h
  cases hx : xs[i]? with
  | none =>
    cases hy : ys[i]? with
    | none => rfl
    | some b => simp [hx, hy] at h
  | some a =>
    cases hy : ys[i]? with
    | none => simp [hx, hy] at h
    | some b => exact congrArg some (tableEq_sound d a b (by simpa only [hx, hy] using h))

theorem listEq_of_segments (d n : ℕ) (xs ys : List (Table d))
    (lx : xs.length = n) (ly : ys.length = n)
    (ok : GraphCutSpan.Kernel.Segment (atEq d xs ys) 0 n) : xs = ys := by
  apply List.ext_getElem
  · exact lx.trans ly.symm
  intro i hi hj
  have e := atEq_sound d xs ys i (ok i (Nat.zero_le _) (lx ▸ hi))
  rw [List.getElem?_eq_getElem hi, List.getElem?_eq_getElem hj] at e
  exact Option.some.inj e

end Levine.ChartWalshPrice.Adaptive.Pivot.Mixed.Cached
