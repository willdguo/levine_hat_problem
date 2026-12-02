import Levine.TriangleSelection
import Levine.TriangleHigh

/-! The selected labels and the residual mass used simultaneously by
the subgroup discount, the spectral estimate, and the exterior price. -/

namespace Levine.Triangle

open Finset
open scoped BigOperators Classical

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

structure WeightPlan (w : ι → ℝ) (s D : ℝ) where
  heavy : Finset ι
  picked : Finset ι
  heavy_iff : ∀ j, j∈heavy ↔ s<w j
  disjoint : Disjoint heavy picked
  u : ℝ
  positive : 0<u
  light : u≤s
  min_picked : ∀ j∈picked, u≤w j
  max_remaining : ∀ j∈(heavy∪picked)ᶜ, w j≤u
  tail : (∑ j∈(heavy∪picked)ᶜ,w j) ≤ D
  last : picked.Nonempty → D-u < ∑ j∈(heavy∪picked)ᶜ,w j
  empty_weight : picked=∅ → u=s

theorem exists_weight_plan (w : ι → ℝ) {s D : ℝ} (hs : 0<s) (hd : s≤D) :
    Nonempty (WeightPlan w s D) := by
  let H := (univ : Finset ι).filter fun j => s<w j
  let L := Hᶜ
  have heavy (j : ι) : j∈H ↔ s<w j := by simp [H]
  obtain ⟨P,sub,tail,mode⟩ := descending_selection w (hs.le.trans hd) L
  have eq : (H∪P)ᶜ=L\P := by ext j; simp [L]
  have dis : Disjoint H P := Finset.disjoint_left.mpr fun _ hj hp => (Finset.mem_compl.mp (sub hp)) hj
  have pr : (∑ j∈(H∪P)ᶜ,w j) ≤ D := eq ▸ tail
  rcases mode with emp | ⟨k,hk,hpos,hmin,hmax,lower⟩
  · subst P
    refine ⟨⟨H,∅,heavy,dis,s,hs,le_rfl,by simp,?_,pr,by simp,fun _=>rfl⟩⟩
    intro j hj
    have h : j∉H := by simpa using hj
    exact le_of_not_gt (mt (heavy j).2 h)
  · have lk : w k≤s := le_of_not_gt (mt (heavy k).2 (Finset.mem_compl.mp (sub hk)))
    refine ⟨⟨H,P,heavy,dis,w k,hpos,lk,hmin,?_,pr,?_,?_⟩⟩
    · rw [eq]; exact hmax
    · intro _; rw [eq]; exact lower
    · intro h
      simp [h] at hk

variable {w : ι → ℝ} {s D : ℝ}

def WeightPlan.selected (P : WeightPlan w s D) := P.heavy∪P.picked

noncomputable def WeightPlan.r (P : WeightPlan w s D) := ∑ j∈P.selectedᶜ,w j

theorem WeightPlan.selected_positive (P : WeightPlan w s D) (j : ι) (h : j∈P.selected) : 0<w j := by
  rcases Finset.mem_union.mp h with h | h
  · exact P.positive.trans (P.light.trans_lt ((P.heavy_iff j).mp h))
  · exact P.positive.trans_le (P.min_picked j h)

theorem WeightPlan.nonheavy_small (P : WeightPlan w s D) (j : ι) (h : j∈P.heavyᶜ) : w j≤s :=
  le_of_not_gt (mt (P.heavy_iff j).2 (Finset.mem_compl.mp h))

theorem WeightPlan.reserve (P : WeightPlan w s D) :
    (∑ j, if j∈P.heavyᶜ then min (w j) P.u else 0) = P.picked.card*P.u+P.r := by
  have part (j : ι) : (if j∈P.heavyᶜ then min (w j) P.u else 0) =
      (if j∈P.picked then P.u else 0)+(if j∈P.selectedᶜ then w j else 0) := by
    by_cases hh : j∈P.heavy
    · have h := Finset.disjoint_left.mp P.disjoint hh
      simp [selected,hh,h]
    · by_cases hp : j∈P.picked
      · simp [selected,hh,hp,min_eq_right (P.min_picked j hp)]
      · have h : j∈(P.heavy∪P.picked)ᶜ := by simp [hh,hp]
        simp [selected,hh,hp,min_eq_left (P.max_remaining j h)]
  simp_rw [part, Finset.sum_add_distrib, ← Finset.sum_filter]
  have comp : (univ.filter fun j => j∉P.selected)=P.selectedᶜ := by ext j; simp
  simp [r,comp]

theorem WeightPlan.exterior_reserve (P : WeightPlan w s D) :
    (∑ j : Light P.heavy, min (w j.val/P.u) 1) = P.picked.card+P.r/P.u := by
  have point (x : ι) : min (w x/P.u) 1 = min (w x) P.u / P.u := by
    rcases le_total (w x) P.u with h | h
    · rw [min_eq_left h,min_eq_left ((div_le_one P.positive).mpr h)]
    · rw [min_eq_right h,min_eq_right ((one_le_div P.positive).mpr h),div_self P.positive.ne']
  have sum' : (∑ j : Light P.heavy, min (w j.val) P.u) = ∑ j, if j∈P.heavyᶜ then min (w j) P.u else 0 := by
    rw [← Finset.sum_filter]
    simp only [Finset.filter_mem_eq_inter, Finset.univ_inter]
    exact (Finset.sum_subtype P.heavyᶜ (fun j => Finset.mem_compl) (fun j => min (w j) P.u)).symm
  simp_rw [point, ← Finset.sum_div, sum', P.reserve, add_div, mul_div_cancel_right₀ _ P.positive.ne']

end Levine.Triangle
