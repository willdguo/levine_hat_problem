import Levine.PolarColumns
import Levine.LocalDoublePolarDual
import Levine.ChartWalshSpaces

/-! One record contains the number of equations in its low byte. Each
following 35-bit field encodes two chart addresses and a cycle. Verify
the cycle against all physical cuts, then accumulate its two coefficients
and its constant term. Zero coefficients and an odd constant exclude the
graph. This is an alternative to checking a list of dependent vectors. -/
namespace Levine.LocalDoubleCut.Polar.Packed

open Anchor CutSpace QuotientBridge SpaceCensus GradientMask PhysicalCutMasks
open ChartWalshPrice.Adaptive
open GraphicMinor.Codes (fromNat)

private def left (r v : ℕ) := fromNat (r+4) (v % 1024)
private def right (r v : ℕ) := fromNat (r+4) ((v >>> 10) % 1024)
private def cycle (v : ℕ) := (v >>> 20) % 32768

def test (r k m : ℕ) : ℕ → ℕ → ℕ → ℕ → Bool
  | 0, _, col, val => col == 0 && parity val == 1
  | n+1, v, col, val =>
    let a := left r v
    let b := right r v
    let h := cycle v
    let x := field (r:=r) k a
    let y := field (r:=r) k b
    m.testBit a.val && m.testBit b.val && dual r k m h &&
      test r k m n (v >>> 35)
        (col ^^^ (insert a.val (h &&& y) ^^^ insert b.val (h &&& x)))
        (val ^^^ (h &&& x &&& y))

def impossible (r k m v : ℕ) := test r k m (v % 256) (v >>> 8) 0 0

variable {r k m n : ℕ} {i j : Point → Fin n}

theorem excludes (patterns : Patterns r) (rep : Represents r k m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (v : ℕ) (ok : impossible r k m v = true) : False := by
  classical
  have realizing (a : Cells r) :
      ∃ X, m.testBit a.val = true → signBits (field (r:=r) k a) = cutMap i j X := by
    by_cases e : m.testBit a.val = true
    · obtain ⟨X, eq⟩ := (rep a).mp e
      exact ⟨X, fun _ => (field_read k a).trans eq.symm⟩
    · exact ⟨0, fun bad => (e bad).elim⟩
  choose X hits using realizing
  let Y := fun a => X a ∘ i
  suffices bad : ∀ t v col val, test r k m t v col val = true →
      applyTo Y col = parity val → False by
    exact bad (v % 256) (v >>> 8) 0 0 ok (by rw [apply_zero]; decide)
  intro t
  induction t with
  | zero =>
    intro v col val passed invariant
    simp only [test, Bool.and_eq_true, beq_iff_eq] at passed
    rw [passed.1, apply_zero, passed.2] at invariant
    exact zero_ne_one invariant
  | succ t ih =>
    intro v col val passed invariant
    simp only [test, Bool.and_eq_true] at passed
    obtain ⟨⟨⟨ha, hb⟩, hc⟩, later⟩ := passed
    have pay := product i j _ _ _ _ _ (hits _ ha) (hits _ hb)
      (cycle_of_dual patterns rep chart rank _ hc)
    apply ih _ _ _ later
    rw [apply_xor, apply_xor, apply_insert, apply_insert, parity_xor, invariant]
    exact congrArg (parity val + ·) pay

def accept (r k : ℕ) (xs : Array ℕ) (a m : ℕ) :=
  xs[a]?.any (impossible r k m)

theorem safe (patterns : Patterns r) (xs : Array ℕ) :
    Pivot.Spaces.Safe r k (accept r k xs) := by
  intro n i j _ _ chart rank a m rep ok
  unfold accept at ok
  cases e : xs[a]? with
  | none => simp [e] at ok
  | some v =>
    rw [e] at ok
    exact (excludes patterns rep chart rank v ok).elim

end Levine.LocalDoubleCut.Polar.Packed
