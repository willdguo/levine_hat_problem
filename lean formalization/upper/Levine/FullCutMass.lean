import Levine.PhysicalLeaderMass

/-! When the physical cut space has its largest possible dimension, every
representative of every quotient word occurs as a physical cut. Choosing
one word of least weight in each coset gives a lower bound on the sum of
the penalties over all physical cuts. -/

namespace Levine.FullCutMass

open Anchor CutSpace QuotientBridge FiniteGame SpaceCensus RankSeven Finset
open scoped BigOperators Classical

set_option maxHeartbeats 1500000

private theorem least_representative (q : Coordinates) :
    ∃ c : Point → Bit, coordinates c = q ∧ size (bits c) = Quotient.leader q := by
  obtain ⟨t, _, ht⟩ := exists_mem_eq_inf' univ_nonempty (distance (bits (zeroSection q)))
  refine ⟨zeroSection q + QuotientSymmetry.simplex t, ?_, ?_⟩
  · rw [map_add, QuotientSymmetry.coordinates_section, QuotientSymmetry.coordinates_simplex, add_zero]
  · rw [← section_leader_eq]
    change _ = univ.inf' _ (distance _)
    rw [ht]
    apply sum_congr rfl
    intro v _
    have bit : ∀ a b : Bit, decide (a+b≠0) = (decide (a≠0) != decide (b≠0)) := by decide
    exact congrArg indicator (bit _ _)

/-- Choosing a shortest representative in every coset is injective because
its image under the quotient map recovers that coset. -/
theorem penalty_sum (W : Space) (S : Submodule Bit (Point → Bit))
    (full : ∀ c : Point → Bit, coordinates c ∈ W → c ∈ S) :
    8 * (Nat.card W : ℤ) - 2 * mass W ≤ ∑ c:S, penalty (bits c.val) := by
  classical
  choose rep image weight using least_representative
  let lift (q : W) : S := ⟨rep q.val, full _ (by rw [image]; exact q.property)⟩
  have inj : Function.Injective lift := by
    intro a b e
    apply Subtype.ext
    exact (image a.val).symm.trans ((congrArg (fun x : S => coordinates x.val) e).trans (image b.val))
  have per (q : W) : 8 - 2 * Quotient.leader q.val ≤ penalty (bits (lift q).val) := by
    simpa only [lift, weight] using penalty_small (bits (rep q.val))
  have first := sum_le_sum (s := (univ : Finset W)) (fun q _ => per q)
  have rest := sum_le_sum_of_subset_of_nonneg (f := fun c : S => penalty (bits c.val))
    (subset_univ (univ.image lift)) (fun c _ _ => penalty_nonneg _)
  rw [sum_image (fun _ _ _ _ e => inj e)] at rest
  rw [sum_sub_distrib, sum_const, card_univ, nsmul_eq_mul, ← Finset.mul_sum] at first
  rw [Nat.card_eq_fintype_card]
  simpa only [mass, mul_comm (Fintype.card W : ℤ) 8] using first.trans rest

/-- At full cut rank the quotient map omits no lift. The argument imposes
no bound on the number of observations used by the decoder. -/
theorem full_space {n r k : ℕ} (i j : Point → Fin n)
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (full : Module.finrank Bit (LinearMap.range (cutMap i j)) = r+4) :
    ∀ c : Point → Bit, coordinates c ∈ decode (Archive.basis r k) →
      c ∈ LinearMap.range (cutMap i j) := by
  have sub : LinearMap.range (cutMap i j) ≤ LinearMap.range (Ambient.packed r k) := by
    rintro _ ⟨x, rfl⟩
    exact (Ambient.packed_range _).mpr (image ▸ LinearMap.mem_range_self (projected i j) x)
  have dim := (Ambient.packed r k).finrank_range_le
  simp only [Quotient.Cube, Module.finrank_pi, Fintype.card_fin] at dim
  have eq := Submodule.eq_of_le_of_finrank_le sub (dim.trans full.ge)
  intro c hc
  exact eq ▸ (Ambient.packed_range c).mpr hc

private theorem combine {A : Type*} (g : A → ℤ) (a b : Fintype A) (m N : ℤ)
    (lo : 8*N-2*m ≤ ∑ c∈@univ A a, g c)
    (hi : 2*(16*m+∑ c∈@univ A b, g c) < 7*(N*16)) : 14*m < 48*N := by
  cases Subsingleton.elim a b
  linarith

theorem strict_full {n r k : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (full : Module.finrank Bit (LinearMap.range (cutMap i j)) = r+4)
    (high : 6 * (wordCount n : ℤ) < ∑ x, ∑ v, value i j f x v) :
    14 * mass (decode (Archive.basis r k)) < 48 * ((2^r : ℕ) : ℤ) := by
  let W := decode (Archive.basis r k)
  have card : Nat.card W = 2^r := by
    rw [Nat.card_eq_fintype_card, Module.card_eq_pow_finrank (K := Bit), rank]
    rfl
  have lower := penalty_sum W _ (full_space i j image full)
  rw [card] at lower
  have upper := strict_cost i j f high
  dsimp only at upper
  rw [image, rank, full, Nat.add_sub_cancel_left, pow_add] at upper
  norm_num only [Nat.reducePow, Nat.cast_ofNat, Nat.cast_mul] at upper
  change 14 * mass W < _
  change 2 * (16 * mass W + _) < _ at upper
  exact combine (fun c : LinearMap.range (cutMap i j) => penalty (bits c.val))
    _ _ (mass W) _ lower upper

end Levine.FullCutMass
