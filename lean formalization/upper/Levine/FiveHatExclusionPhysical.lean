import Levine.FiveHatAnchorPhysical
import Levine.FiveHatExclusions

/-! The three five-hat graphs and their sixteen excluded normals inside
a game with arbitrarily many hats. The common decoded label may depend
on every hat the strategy observes. -/

namespace Levine.FiveHats.Exclusions

open Anchor Certificate CutSpace Finset QuotientBridge
open scoped BigOperators Classical

/-- The ordered graph edges are exactly the nominated endpoint pairs
after an embedding of its five vertices in the physical hat indices. -/
def Realizes {n : ℕ} (s : Fin 3) (e : Head ↪ Fin n) (i j : Point → Fin n) : Prop :=
  ∀ v : Slot, i (numbered v) = e (edge s v).1 ∧ j (numbered v) = e (edge s v).2

def actualCut {n : ℕ} (i j : Point → Fin n) (f : FiniteGame.Word n → Four →ₗ[Bit] Bit)
    (t : Slot) : ℚ :=
  (↑(∑ v : Point, if member (numbered t).1 v then ∑ x, value i j f x v else 0) : ℚ) /
    wordCount n

private theorem decoded_row {n : ℕ} (s : Fin 3) (e : Head ↪ Fin n) {i j : Point → Fin n}
    (he : Realizes s e i j) (f : FiniteGame.Word n → Four →ₗ[Bit] Bit) (t : Slot) :
    expectation uniform (FiveHatAnchor.decoded e f) (fun x r => (exterior s t x r : ℚ)) =
      actualCut i j f t := by
  have inside : ∀ t v : Slot, SevenHat.oddDot (t.val+1) (v.val+1) =
      member (numbered t).1 (numbered v) := by decide +kernel
  have hc (x : FiniteGame.Word n) (v : Slot) :
      (bit (FiveHatAnchor.code (fun k => x (e k))) (edge s v).1 -
        bit (FiveHatAnchor.code (fun k => x (e k))) (edge s v).2) *
        phase (SevenPhysical.label (f x)) v = value i j f x (numbered v) := by
    change (FiveHatAnchor.bit _ _ - FiveHatAnchor.bit _ _) * _ = _
    simp only [phase, value, FiveHatAnchor.bit_code, SevenPhysical.label_sign, (he v).1, (he v).2]
  change expectation FiveHatAnchor.uniform _ _ = _
  rw [FiveHatAnchor.decoded_expectation, actualCut, div_eq_inv_mul]
  congr 1
  rw [← numbered.sum_comp
    (fun v => if member (numbered t).1 v then ∑ x, value i j f x v else 0)]
  simp only [exterior, Int.cast_sum, inside, hc]
  rw [sum_comm]
  apply sum_congr rfl
  intro v _
  split <;> simp_all

/-- If the nominated normal is least, at least one physical cut is
strictly below 16/5. The selector is arbitrary on all of its inputs. -/
theorem exists_low_physical_cut {n : ℕ} (k : Fin 16) (e : Head ↪ Fin n)
    {i j : Point → Fin n} (he : Realizes (shape k) e i j)
    (f : FiniteGame.Word n → Four →ₗ[Bit] Bit)
    (hmin : ∀ t, actualCut i j f (anchor k) ≤ actualCut i j f t) :
    ∃ t, actualCut i j f t < 16/5 := by
  by_contra! h
  apply rejected_impossible k (FiveHatAnchor.decoded e f)
  constructor
  · intro t
    exact (h t).trans_eq (decoded_row (shape k) e he f t).symm
  · intro t
    exact (decoded_row (shape k) e he f (anchor k)).trans_le
      ((hmin t).trans_eq (decoded_row (shape k) e he f t).symm)

private theorem actualCut_eq_cut {n : ℕ} (hn : 0 < n) (g : FiniteGame.Strategy n)
    (S : Four →ₗ[Bit] Observations n) (i j : Point → Fin n)
    (f : FiniteGame.Word n → Four →ₗ[Bit] Bit)
    (hr : ∀ v : Point, halfRange hn g (S v.1) =
      (↑(∑ x, value i j f x v) : ℝ) / wordCount n) (t : Slot) :
    (actualCut i j f t : ℝ) = cut (halfRange hn g) S (linear (numbered t).1) := by
  rw [actualCut, cut_eq_sum]
  push_cast
  rw [Finset.sum_div]
  apply sum_congr rfl
  intro v _
  split
  · push_cast
    simpa only [Int.cast_sum] using (hr v).symm
  · simp

private theorem normal_ne_zero (t : Slot) : linear (numbered t).1 ≠ 0 := by
  obtain ⟨v,hv⟩ := (by decide : ∀ s : Point, ∃ v : Four, dot s.1 v ≠ 0) (numbered t)
  intro h
  exact hv (by simpa using DFunLike.congr_fun h v)

/-- For the actual maximizing and minimizing hats of a finite
strategy, a realized graph with its designated least normal cannot be
a high extension. -/
theorem physical_excludes {n : ℕ} (hn : 2 ≤ n) (g : FiniteGame.Strategy n)
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange (by omega) g) T)
    (y : Observations n) (k : Fin 16) (e : Head ↪ Fin n)
    (he : Realizes (shape k) e (fun v => Ordered.firstHat hn g (extend T y v.1))
      (fun v => Ordered.secondHat hn g (extend T y v.1)))
    (hmin : ∀ t : Slot,
      cut (halfRange (by omega) g) (extend T y) (linear (numbered (anchor k)).1) ≤
      cut (halfRange (by omega) g) (extend T y) (linear (numbered t).1)) :
    Anchor.exterior (halfRange (by omega) g) T y < 16/5 := by
  let S := extend T y
  let i := fun v : Point => Ordered.firstHat hn g (S v.1)
  let j := fun v : Point => Ordered.secondHat hn g (S v.1)
  let f := fun x : FiniteGame.Word n => selectedLabel S (g x)
  have eqCut := actualCut_eq_cut (by omega) g S i j f (Ordered.range_eq hn g S)
  have hmins (t : Slot) : actualCut i j f (anchor k) ≤ actualCut i j f t := by
    have hreal : (actualCut i j f (anchor k) : ℝ) ≤ (actualCut i j f t : ℝ) := by
      rw [eqCut, eqCut]
      exact hmin t
    exact_mod_cast hreal
  obtain ⟨t, ht⟩ := exists_low_physical_cut k e (i := i) (j := j) he f hmins
  have hreal : (actualCut i j f t : ℝ) < ((16/5 : ℚ) : ℝ) := Rat.cast_lt.mpr ht
  push_cast at hreal
  rw [eqCut] at hreal
  exact (exterior_le_cut _ hT y _ (normal_ne_zero t)).trans_lt hreal

end Levine.FiveHats.Exclusions
