import Levine.RankSevenPlane
import Mathlib.LinearAlgebra.Dimension.Constructions

/-! In a nonbipartite graph the distinct nonzero vertex stars contain
at least one more member than the dimension of the cut space. Their
total weight is at most twice the number of physical edges. -/

namespace Levine.RankSeven

open Anchor CutSpace QuotientBridge GraphReduction Finset
open scoped Classical BigOperators

def star {n : ℕ} (i j : Point→Fin n) (a : Fin n) : Point→Bit := cutMap i j (vertex a)

noncomputable def stars {n : ℕ} (i j : Point→Fin n) : Finset (Point→Bit) :=
  (univ.image (star i j)).erase 0

theorem star_support {n : ℕ} (i j : Point→Fin n) (distinct : ∀ v,i v≠j v)
    (a : Fin n) (v : Point) : star i j a v≠0 ↔ a=i v ∨ a=j v := by
  change cutMap i j (vertex a) v≠0 ↔ _
  rw [star_value]
  by_cases h : a=i v
  · subst a; simp [distinct v]
  · by_cases h' : a=j v
    · subst a; simp [h]
    · simp [h,h']

theorem star_incident {n : ℕ} (i j : Point→Fin n) (distinct : ∀ v,i v≠j v) (v : Point) :
    star i j (i v)∈stars i j := by
  apply mem_erase.mpr
  refine ⟨fun eq=>?_ ,mem_image_of_mem _ (mem_univ _)⟩
  exact ((star_support i j distinct _ v).mpr (Or.inl rfl)) (congrFun eq v)

theorem star_in_range {n : ℕ} (i j : Point→Fin n) {s} (hs : s∈stars i j) :
    s∈LinearMap.range (cutMap i j) := by
  obtain ⟨k,_,rfl⟩ := mem_image.mp (mem_erase.mp hs).2
  exact LinearMap.mem_range_self _ _

private theorem separating_edge {n : ℕ} (i j : Point→Fin n) (distinct : ∀ v,i v≠j v)
    (odd : ¬∃ side : Fin n→Bool,∀ v,side (i v)≠side (j v)) :
    ∃ v,star i j (i v)≠star i j (j v) := by
  by_contra! same
  let S := LinearMap.range (cutMap i j)
  let T := stars i j
  have full : (∑ s∈T,s)=(fun _ : Point=>(1:Bit)) := by
    funext v
    rw [sum_apply]
    have each (s) (hs : s∈T) : s v=if s=star i j (i v) then 1 else 0 := by
      obtain ⟨k,_,rfl⟩ := mem_image.mp (mem_erase.mp (show s∈stars i j from hs)).2
      by_cases eq : star i j k=star i j (i v)
      · rw [if_pos eq,eq]
        exact ((by decide : ∀ b : Bit, b≠0 → b=1) _) ((star_support i j distinct _ v).mpr (Or.inl rfl))
      · rw [if_neg eq]
        by_contra hn
        rcases (star_support i j distinct _ v).mp hn with rfl|rfl
        · exact eq rfl
        · exact eq (same v).symm
    rw [sum_congr rfl each]
    simp [T,star_incident i j distinct v]
  have inside : (∑ s∈T,s)∈S := S.sum_mem (fun s hs=>star_in_range i j hs)
  obtain ⟨color,hc⟩ := full ▸ inside
  apply odd
  refine ⟨fun k=>decide (color k≠0),fun v=>?_⟩
  have hv := congrFun hc v
  exact (by decide : ∀ a b : Bit,a+b=1→decide (a≠0)≠decide (b≠0)) _ _ hv

private theorem stars_sum {n : ℕ} (i j : Point→Fin n) : (∑ a,star i j a)=0 := by
  funext v
  simp only [sum_apply,star,star_value,sum_add_distrib]
  simp
  decide

theorem stars_card {n : ℕ} (i j : Point→Fin n) (distinct : ∀ v,i v≠j v)
    (odd : ¬∃ side : Fin n→Bool,∀ v,side (i v)≠side (j v)) :
    Module.finrank Bit (LinearMap.range (cutMap i j))+1 ≤ (stars i j).card := by
  obtain ⟨v,hv⟩ := separating_edge i j distinct odd
  let a := i v
  let s := star i j a
  let T := (stars i j).erase s
  let W := Submodule.span Bit (T : Set (Point→Bit))
  have unique (k : Fin n) (hk : k≠a) : star i j k≠s := by
    intro he
    have h1 : star i j k v≠0 := he ▸ (star_support i j distinct _ v).mpr (Or.inl rfl)
    rcases (star_support i j distinct k v).mp h1 with e|e
    · exact hk e
    · exact hv (e ▸ he).symm
  have remaining (k : Fin n) (hk : k≠a) : star i j k∈W := by
    by_cases h0 : star i j k=0
    · rw [h0];exact W.zero_mem
    · apply Submodule.subset_span
      exact mem_erase.mpr ⟨unique k hk,mem_erase.mpr ⟨h0,mem_image_of_mem _ (mem_univ _)⟩⟩
  have dep : s∈W := by
    have he := (univ : Finset (Fin n)).sum_erase_add (star i j) (mem_univ a)
    rw [stars_sum] at he
    have eq : s= -(∑ k∈univ.erase a,star i j k) := by
      apply eq_neg_of_add_eq_zero_left
      simpa only [add_comm,s] using he
    rw [eq]
    exact W.neg_mem (W.sum_mem (fun k hk=>remaining k (mem_erase.mp hk).1))
  have sub : LinearMap.range (cutMap i j)≤W := by
    rw [range_vertices]
    apply Submodule.span_le.mpr
    rintro _ ⟨k,rfl⟩
    by_cases e:k=a
    · subst k;exact dep
    · exact remaining k e
  have le := (Submodule.finrank_mono sub).trans (finrank_span_finset_le_card (R:=Bit) T)
  have eq : T.card+1=(stars i j).card :=
    card_erase_add_one (show s∈stars i j from star_incident i j distinct v)
  omega

theorem stars_weight {n : ℕ} (i j : Point→Fin n) (distinct : ∀ v,i v≠j v) :
    (∑ s∈stars i j,size (bits s))≤30 := by
  have nonneg (c : Point→Bit) : 0≤size (bits c) := sum_nonneg (fun v _=>
    (by decide : ∀ b : Bool, 0 ≤ indicator b) _)
  have a := sum_le_sum_of_subset_of_nonneg (erase_subset (s:=univ.image (star i j)) 0)
    (fun s _ _ => nonneg s)
  have b := sum_image_le_of_nonneg (s:=univ) (g:=star i j) (f:=fun c=>size (bits c)) (fun z _=>nonneg z)
  have c := star_handshake i j distinct univ
  change (∑ k,size (bits (star i j k)))=2*((univ : Finset Point).card : ℤ) at c
  rw [card_univ,point_count] at c
  norm_num at c
  exact (a.trans b).trans c.le

end Levine.RankSeven
