import Levine.Triangle
import Mathlib.Data.Finset.Card

/-! Greedy selection of the largest remaining light labels. The last
selected weight determines the strict lower bound on the residual. -/

namespace Levine.Triangle

open Finset
open scoped BigOperators Classical

theorem descending_selection {ι : Type*} [DecidableEq ι] (w : ι → ℝ) {D : ℝ}
    (hD : 0 ≤ D) (R : Finset ι) :
    ∃ P : Finset ι, P ⊆ R ∧ (∑ j ∈ R \ P, w j) ≤ D ∧
      (P = ∅ ∨ ∃ k ∈ P, 0 < w k ∧ (∀ j ∈ P, w k ≤ w j) ∧
        (∀ j ∈ R \ P, w j ≤ w k) ∧ D-w k < ∑ j ∈ R \ P, w j) := by
  classical
  induction R using Finset.strongInductionOn with
  | _ R ih =>
    by_cases small : (∑ j ∈ R, w j) ≤ D
    · exact ⟨∅, empty_subset _, by simpa using small, Or.inl rfl⟩
    · have large := lt_of_not_ge small
      have nonempty : R.Nonempty := by
        by_contra h
        simp [Finset.not_nonempty_iff_eq_empty.mp h] at large
        linarith
      obtain ⟨k,hk,biggest⟩ := Finset.exists_max_image R w nonempty
      have pos : 0 < w k := by
        by_contra! h
        have H : (∑ j ∈ R, w j) ≤ 0 := Finset.sum_nonpos fun j hj => (biggest j hj).trans h
        linarith
      obtain ⟨P,sub,price,mode⟩ := ih (R.erase k) (Finset.erase_ssubset hk)
      have rem : R \ insert k P = (R.erase k) \ P := by
        ext j
        simp [Finset.mem_sdiff, and_assoc, and_left_comm]
      have sub' : insert k P ⊆ R := Finset.insert_subset hk (sub.trans (Finset.erase_subset _ _))
      refine ⟨insert k P, sub', rem ▸ price, Or.inr ?_⟩
      rcases mode with empty | ⟨j,hj,hpos,hmin,hmax,hd⟩
      · subst P
        refine ⟨k, Finset.mem_insert_self _ _, pos, by simp, ?_, ?_⟩
        · exact fun j h => biggest j (Finset.mem_sdiff.mp h).1
        · rw [rem, Finset.sdiff_empty]
          have total := Finset.add_sum_erase R w hk
          linarith
      · refine ⟨j, Finset.mem_insert_of_mem hj, hpos, ?_, ?_, ?_⟩
        · intro i hi
          rcases Finset.mem_insert.mp hi with e | h
          · subst i
            exact biggest j (Finset.mem_of_mem_erase (sub hj))
          · exact hmin i h
        · rwa [rem]
        · rwa [rem]

/-- Whenever a class has more mass than the whole residual budget,
that class contains at least one selected label. -/
theorem represented_class {ι : Type*} [Fintype ι] [DecidableEq ι] (w : ι → ℝ) (hw : ∀ j, 0 ≤ w j)
    (J P : Finset ι) {D : ℝ} (mass : D < ∑ j ∈ J, w j) (tail : (∑ j ∈ Pᶜ, w j) ≤ D) :
    (J ∩ P).Nonempty := by
  by_contra h
  have hs : J ⊆ Pᶜ := by
    intro j hj
    exact Finset.mem_compl.mpr fun hp => h ⟨j, Finset.mem_inter.mpr ⟨hj,hp⟩⟩
  have H := Finset.sum_le_sum_of_subset_of_nonneg hs (fun j _ _ => hw j)
  linarith

end Levine.Triangle
