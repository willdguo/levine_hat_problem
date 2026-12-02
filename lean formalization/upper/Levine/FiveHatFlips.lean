import Levine.FiveHatDistinctPhysical
import Levine.FiveHatFirstPrices
import Levine.Orbit

/-! Flip the output hats in a fixed partition, and translate by the
old three-dimensional anchor. Uniform independent flip parameters
give the uniform measure on the generated subgroup, including when
some bins are empty or some generators are redundant. -/

namespace Levine.FiveHats.Flips

open Anchor FiniteGame Finset
open scoped BigOperators Classical

/-- Every fiber of a surjective homomorphism of finite groups has the
same cardinality. The identity follows by averaging its translates. -/
theorem uniform_image {G H : Type*} [AddCommGroup G] [AddCommGroup H] [Fintype G] [Fintype H]
    (f : G →+ H) (surj : Function.Surjective f) (R : H → ℝ) :
    (Fintype.card H : ℝ) * (∑ g : G, R (f g)) = (Fintype.card G : ℝ) * ∑ h : H, R h := by
  have lhs (h : H) : (∑ g : G, R (h + f g)) = ∑ g : G, R (f g) := by
    obtain ⟨a,rfl⟩ := surj h
    simpa only [Equiv.coe_addLeft, map_add] using Equiv.sum_comp (Equiv.addLeft a) (fun g => R (f g))
  have rhs (g : G) : (∑ h : H, R (h + f g)) = ∑ h : H, R h := Equiv.sum_comp (Equiv.addRight (f g)) R
  have hh := Finset.sum_comm (s := (univ : Finset H)) (t := (univ : Finset G))
    (f := fun h g => R (h+f g))
  simpa only [lhs, rhs, Finset.sum_const, Finset.card_univ, nsmul_eq_mul] using hh

variable {n : ℕ} {O : Type*}

/-- The five reference bins and the unused old-frequency bins. -/
def binShift (bin : Fin n → Head ⊕ O) : ((Head → Bit) × (O → Bit)) →ₗ[Bit] Observations n where
  toFun z i := (bin i).elim z.1 z.2
  map_add' x y := by
    funext i
    change (bin i).elim (x.1 + y.1) (x.2 + y.2) = (bin i).elim x.1 x.2 + (bin i).elim y.1 y.2
    cases bin i <;> rfl
  map_smul' c x := by
    funext i
    change (bin i).elim (c • x.1) (c • x.2) = c • (bin i).elim x.1 x.2
    cases bin i <;> rfl

def generators (T : Three →ₗ[Bit] Observations n) (bin : Fin n → Head ⊕ O) :
    (Three × ((Head → Bit) × (O → Bit))) →ₗ[Bit] Observations n :=
  T.comp (LinearMap.fst _ _ _) + (binShift bin).comp (LinearMap.snd _ _ _)

theorem anchor_mem (T : Three →ₗ[Bit] Observations n) (bin : Fin n → Head ⊕ O) (t : Three) :
    T t ∈ (LinearMap.range (generators T bin)) := by
  refine ⟨(t,0), ?_⟩
  change T t + binShift bin 0 = T t
  simp

def flipBits (z : FlipPattern) (j : Head) : Bit := bitToHat.symm (z.val.testBit (4-j.val))

private theorem flip_bijective : Function.Bijective flipBits := by decide +kernel
noncomputable def flipEquiv : FlipPattern ≃ (Head → Bit) := Equiv.ofBijective flipBits flip_bijective

theorem character_flip (z : FlipPattern) (j : Head) : hatCharacter (flipBits z j) = wordSign z j := by
  simp [hatCharacter, flipBits, signed, wordSign]

/-- Fixing the anchor translate and the unused-bin flips leaves one
independent sign in each of the five nominated bins. -/
def modeAt (bin : Fin n → Head ⊕ O) (fixed : Observations n) (rest : O → Bit) (i : Fin n) :
    Distinct.Mode := match bin i with
  | .inl j => FirstCycle.headMode j (bitToHat (fixed i))
  | .inr b => (5, bitToHat (fixed i + rest b))

theorem phase_at (bin : Fin n → Head ⊕ O) (fixed : Observations n) (rest : O → Bit)
    (z : FlipPattern) (i : Fin n) :
    hatCharacter ((fixed + binShift bin (flipBits z, rest)) i) =
      Distinct.selectedPhase z (modeAt bin fixed rest i) := by
  cases hb : bin i with
  | inl j =>
    change hatCharacter (fixed i + (bin i).elim (flipBits z) rest) = _
    rw [hb]
    change hatCharacter (fixed i + flipBits z j) = _
    rw [hatCharacter_add, character_flip]
    cases h : bitToHat (fixed i) <;>
      simp [hatCharacter, signed, modeAt, hb, h, FirstCycle.headMode,
        Distinct.selectedPhase, Distinct.binSign, j.isLt]
  | inr b =>
    change hatCharacter (fixed i + (bin i).elim (flipBits z) rest) = _
    rw [hb]
    cases h : bitToHat (fixed i + rest b) <;>
      simp [hatCharacter, signed, modeAt, hb, h, Distinct.selectedPhase, Distinct.binSign]

theorem coset_bound [Fintype O] (R : Observations n → ℝ) (T : Three →ₗ[Bit] Observations n)
    (bin : Fin n → Head ⊕ O) (y : Observations n) (M : ℝ)
    (slices : ∀ t rest, (∑ z : FlipPattern, R ((y+T t) + binShift bin (flipBits z,rest))) ≤ 32*M) :
    (∑ k : (LinearMap.range (generators T bin)), R (y+k.1)) ≤ (Fintype.card (LinearMap.range (generators T bin)) : ℝ) * M := by
  let F := generators T bin
  let G := Three × ((Head → Bit) × (O → Bit))
  have hc : Fintype.card (Head → Bit) = 32 := by decide
  have each (t : Three) (rest : O → Bit) :
      (∑ z : Head → Bit, R ((y+T t)+binShift bin (z,rest))) ≤ 32*M := by
    rw [← flipEquiv.sum_comp (fun z => R ((y+T t)+binShift bin (z,rest)))]
    exact slices t rest
  have hG : (∑ a : G, R (y+F a)) ≤ (Fintype.card G : ℝ)*M := by
    rw [Fintype.sum_prod_type]
    simp_rw [Fintype.sum_prod_type]
    change (∑ t : Three, ∑ z : Head → Bit, ∑ rest : O → Bit,
      R (y+(T t+binShift bin (z,rest)))) ≤ _
    simp_rw [← add_assoc, Finset.sum_comm (s := (univ : Finset (Head → Bit)))
      (t := (univ : Finset (O → Bit)))]
    calc
      _ ≤ ∑ _t : Three, ∑ _r : O → Bit, 32*M :=
        sum_le_sum fun t _ => sum_le_sum fun r _ => each t r
      _ = _ := by simp only [G, Fintype.card_prod, hc, Nat.cast_mul, Nat.cast_ofNat,
        Finset.sum_const, Finset.card_univ, nsmul_eq_mul]; ring
  have hi := uniform_image F.rangeRestrict.toAddMonoidHom F.surjective_rangeRestrict
    (fun k : LinearMap.range F => R (y+k.1))
  have hg : (0 : ℝ) < Fintype.card G := Nat.cast_pos.mpr Fintype.card_pos
  apply le_of_mul_le_mul_left _ hg
  calc
    (Fintype.card G : ℝ) * (∑ k : LinearMap.range F, R (y+k.1)) =
        (Fintype.card (LinearMap.range F) : ℝ) * ∑ a : G, R (y+F a) := hi.symm
    _ ≤ _ := mul_le_mul_of_nonneg_left hG (by positivity)
    _ = _ := by ring

/-- A single partition valid at every high seed gives the global
exterior bound. The subgroup always contains all anchor translations. -/
theorem all_seeds [Fintype O] (R : Observations n → ℝ) (T : Three →ₗ[Bit] Observations n)
    (bin : Fin n → Head ⊕ O)
    (slices : ∀ y, 16/5 < exterior R T y → ∀ t rest,
      (∑ z : FlipPattern, R ((y+T t)+binShift bin (flipBits z,rest))) ≤ 32*(2/5)) :
    (∑ y, exterior R T y) ≤ (Fintype.card (Observations n) : ℝ)*(16/5) :=
  sum_le_of_high_coset R T (LinearMap.range (generators T bin)).toAddSubgroup (anchor_mem T bin)
    (fun y hy => by
      have h := coset_bound R T bin y _ (slices y hy)
      have fe := Subsingleton.elim (generators T bin).fintypeRange
        ((LinearMap.range (generators T bin)).toAddSubgroup.instFintypeSubtypeMemOfDecidablePred)
      rwa [fe] at h)

end Levine.FiveHats.Flips
