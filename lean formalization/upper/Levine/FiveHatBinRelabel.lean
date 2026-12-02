import Levine.FiveHatFlipScores

/-! The subgroup is fixed by the physical partition into bins. Which
five bins are used as the active reference bins may vary with the
high seed. Relabeling the complete set of bins preserves the subgroup. -/

namespace Levine.FiveHats.Flips

open Anchor FiniteGame Finset HiddenSigns
open scoped BigOperators Classical

variable {n : ℕ} {B O : Type*}

def allShift (label : Fin n → B) : (B → Bit) →ₗ[Bit] Observations n where
  toFun z i := z (label i)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def allGenerators (T : Three →ₗ[Bit] Observations n) (label : Fin n → B) :
    (Three × (B → Bit)) →ₗ[Bit] Observations n :=
  T.comp (LinearMap.fst _ _ _) + (allShift label).comp (LinearMap.snd _ _ _)

theorem same_subgroup (T : Three →ₗ[Bit] Observations n) (label : Fin n → B) (e : B ≃ Head ⊕ O) :
    (LinearMap.range (allGenerators T label)) = (LinearMap.range (generators T (fun i => e (label i)))) := by
  ext y
  constructor
  · rintro ⟨⟨t,z⟩,rfl⟩
    let h : Head → Bit := fun j => z (e.symm (.inl j))
    let r : O → Bit := fun j => z (e.symm (.inr j))
    refine ⟨(t,h,r), ?_⟩
    funext i
    change T t i + (e (label i)).elim h r = T t i + z (label i)
    cases he : e (label i) with
    | inl j =>
      change T t i + z (e.symm (.inl j)) = T t i + z (label i)
      rw [← he, e.symm_apply_apply]
    | inr j =>
      change T t i + z (e.symm (.inr j)) = T t i + z (label i)
      rw [← he, e.symm_apply_apply]
  · rintro ⟨⟨t,h,r⟩,rfl⟩
    exact ⟨(t,fun j => (e j).elim h r), rfl⟩

/-- The stable partition is the same at all seeds. Every high seed
may make its own choice of which five bins to average over first. -/
theorem exterior_from_relabelled_slices [Fintype B] [Fintype O]
    (R : Observations n → ℝ) (T : Three →ₗ[Bit] Observations n) (label : Fin n → B)
    (localBounds : ∀ y, 16/5 < exterior R T y → ∃ e : B ≃ Head ⊕ O,
      ∀ t rest, (∑ z : FlipPattern, R ((y+T t) + binShift (fun i => e (label i)) (flipBits z,rest))) ≤
        32*(2/5)) :
    (∑ y, exterior R T y) ≤ (Fintype.card (Observations n) : ℝ)*(16/5) := by
  let F := allGenerators T label
  apply sum_le_of_high_coset R T (LinearMap.range F).toAddSubgroup
  · intro t
    refine ⟨(t,0), ?_⟩
    change T t + allShift label 0 = T t
    simp
  · intro y hy
    obtain ⟨e,h⟩ := localBounds y hy
    let bin := fun i => e (label i)
    have rg : (LinearMap.range F).toAddSubgroup = (LinearMap.range (generators T bin)).toAddSubgroup :=
      congrArg Submodule.toAddSubgroup (same_subgroup T label e)
    rw [rg]
    have hc := coset_bound R T bin y _ h
    have fe := Subsingleton.elim (generators T bin).fintypeRange
      ((LinearMap.range (generators T bin)).toAddSubgroup.instFintypeSubtypeMemOfDecidablePred)
    rwa [fe] at hc

theorem physical_upper_of_relabelled_slices [Fintype B] [Fintype O]
    (hn : 0 < n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n) (label : Fin n → B)
    (localBounds : ∀ y, 16/5 < exterior (halfRange hn g) T y → ∃ b : B ≃ Head ⊕ O,
      ∀ t rest, ∃ (m : ℕ) (e : Hat m ≃ Fin n) (f : Distinct.Rule m),
        (∀ x h, (f x h).2 = modeAt (fun i => b (label i)) (y+T t) rest (g (inputs e (x,h)))) ∧
        Distinct.actualMeanHalfRange f ≤ 2/5) : bestValue hn g ≤ 2/5 := by
  have hh := exterior_from_relabelled_slices (halfRange hn g) T label (fun y hy => by
    obtain ⟨b,hs⟩ := localBounds y hy
    refine ⟨b,fun t rest => ?_⟩
    obtain ⟨m,e,f,hm,hu⟩ := hs t rest
    have hr : (Distinct.actualMeanHalfRange f : ℝ) ≤ 2/5 := by
      calc
        _ ≤ ((2/5 : ℚ) : ℝ) := Rat.cast_le.mpr hu
        _ = _ := by norm_num
    exact (physical_slice hn e g _ (y+T t) rest f hm).trans (mul_le_mul_of_nonneg_left hr (by norm_num)))
  rw [sum_physical_exterior, observation_count] at hh
  have hh' := le_of_mul_le_mul_left hh (wordCount_pos n)
  linarith

/-- Reversing a reference sign on any of the active bins translates
the independent flip vector and preserves the complete slice sum. -/
theorem shift_reference_signs (R : Observations n → ℝ) (bin : Fin n → Head ⊕ O)
    (fixed : Observations n) (rest : O → Bit) (twist : Head → Bit) :
    (∑ z : FlipPattern, R (fixed + binShift bin (flipBits z,rest))) =
      ∑ z : FlipPattern, R ((fixed+binShift bin (twist,0))+binShift bin (flipBits z,rest)) := by
  have hw (z : Head → Bit) : (fixed+binShift bin (twist,0))+binShift bin (z,rest) =
      fixed+binShift bin (twist+z,rest) := by
    rw [add_assoc, ← map_add]
    simp only [Prod.mk_add_mk, zero_add]
  calc
    _ = ∑ z : Head → Bit, R (fixed+binShift bin (z,rest)) :=
      flipEquiv.sum_comp (fun z => R (fixed+binShift bin (z,rest)))
    _ = ∑ z : Head → Bit, R (fixed+binShift bin (twist+z,rest)) :=
      (Equiv.sum_comp (Equiv.addLeft twist) (fun z => R (fixed+binShift bin (z,rest)))).symm
    _ = ∑ z : Head → Bit, R ((fixed+binShift bin (twist,0))+binShift bin (z,rest)) := by simp only [hw]
    _ = _ := (flipEquiv.sum_comp (fun z => R ((fixed+binShift bin (twist,0))+binShift bin (z,rest)))).symm

/-- Each seed may choose its own active bins, and each slice may use
its own reference signs. The physical subgroup still comes from the
single fixed partition of physical output hats. -/
theorem physical_upper_of_shifted_slices [Fintype B] [Fintype O]
    (hn : 0 < n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n) (label : Fin n → B)
    (localBounds : ∀ y, 16/5 < exterior (halfRange hn g) T y → ∃ b : B ≃ Head ⊕ O,
      ∀ t rest, ∃ (twist : Head → Bit) (m : ℕ) (e : Hat m ≃ Fin n) (f : Distinct.Rule m),
        (∀ x h, (f x h).2 = modeAt (fun i => b (label i))
          ((y+T t)+binShift (fun i => b (label i)) (twist,0)) rest (g (inputs e (x,h)))) ∧
        Distinct.actualMeanHalfRange f ≤ 2/5) : bestValue hn g ≤ 2/5 := by
  have hh := exterior_from_relabelled_slices (halfRange hn g) T label (fun y hy => by
    obtain ⟨b,hs⟩ := localBounds y hy
    refine ⟨b,fun t rest => ?_⟩
    obtain ⟨tw,m,e,f,hm,hu⟩ := hs t rest
    rw [shift_reference_signs (halfRange hn g) _ _ _ tw]
    have hr : (Distinct.actualMeanHalfRange f : ℝ) ≤ 2/5 := by
      calc
        _ ≤ ((2/5 : ℚ) : ℝ) := Rat.cast_le.mpr hu
        _ = _ := by norm_num
    exact (physical_slice hn e g _ _ rest f hm).trans (mul_le_mul_of_nonneg_left hr (by norm_num)))
  rw [sum_physical_exterior, observation_count] at hh
  have hh' := le_of_mul_le_mul_left hh (wordCount_pos n)
  linarith

end Levine.FiveHats.Flips
