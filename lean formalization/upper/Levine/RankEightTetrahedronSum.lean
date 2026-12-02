import Levine.RankEightTetrahedronBounds

/-! Sum the coefficient bounds over the annihilator. In dimension
four the expensive coefficient is paired with the three syndromes
3, 12, and 15. Their exterior words sum to zero, so at least one
of the three pair sums is at most 60. -/

namespace Levine.RankEight.Tetrahedron

open Finset
open scoped BigOperators Classical

abbrev Syndrome := Fin 16

def addCode (i j : Syndrome) : Syndrome := Fin.ofNat 16 (i.val ^^^ j.val)
def nonzero : Finset Syndrome := univ.erase 0
def ordinary : Finset Syndrome := {4,5,6,7,8,9,10,11}
def paired (c : Syndrome) : Finset Syndrome := {c,3,addCode 3 c,12,addCode 12 c,15,addCode 15 c}

def base (s : Syndrome) : ℤ :=
  if largeSyndrome s.val then 36 else if s=3 then 50 else if s=12 ∨ s=15 then 46 else 12

private theorem sparse_cap (s : Syndrome) (b : ℕ) :
    upper .tetrahedron s.val b ≤ 50 + if b=1 then 62 else 0 := by
  fin_cases s <;> simp [upper,largeSyndrome] <;> split_ifs <;> omega

private theorem base_cap (s : Syndrome) (b : ℕ) (h : ¬(largeSyndrome s.val=true ∧ b=1)) :
    upper .tetrahedron s.val b ≤ base s + if b=511 then 12 else 0 := by
  have eq (x : Syndrome) : s=x ↔ s.val=x.val := Fin.ext_iff
  fin_cases s <;> simp_all [base,upper,largeSyndrome]
  all_goals split_ifs <;> omega

private theorem one_bonus {ι : Type*} [DecidableEq ι] (p : Finset ι) (a c : ι → ℤ)
    (b : ι → ℕ) (v : ℕ) (k : ℤ) (hk : 0≤k) (inj : Set.InjOn b (p : Set ι))
    (upper : ∀ i∈p, a i≤c i + if b i=v then k else 0) : ∑ i∈p, a i≤(∑ i∈p,c i)+k := by
  by_cases present : ∃ j∈p,b j=v
  · obtain ⟨j,hj,bj⟩ := present
    have one (i) (hi : i∈p) : b i=v ↔ i=j := ⟨fun h => inj hi hj (h.trans bj.symm),fun h => h ▸ bj⟩
    calc
      ∑ i∈p,a i ≤ ∑ i∈p,(c i + if i=j then k else 0) :=
        sum_le_sum fun i hi => by simpa only [one i hi] using upper i hi
      _ = _ := by simp [sum_add_distrib,hj]
  · have ub : ∑ i∈p,a i ≤ ∑ i∈p,c i := sum_le_sum fun i hi => by
      simpa only [if_neg (fun h => present ⟨i,hi,h⟩),add_zero] using upper i hi
    omega

theorem sparse_sum (p : Finset Syndrome) (a : Syndrome → ℤ) (b : Syndrome → ℕ)
    (inj : Set.InjOn b (p : Set Syndrome)) (small : p.card≤7)
    (bounds : ∀ i∈p, a i≤upper .tetrahedron i.val (b i)) : ∑ i∈p,a i≤412 := by
  have h := one_bonus p a (fun _ => 50) b 1 62 (by decide) inj
    (fun i hi => (bounds i hi).trans (sparse_cap i (b i)))
  simp only [sum_const,nsmul_eq_mul] at h
  omega

private theorem base_sum : ∑ i∈nonzero,base i=382 := by decide +kernel

private theorem cheap_cap : ∀ i∈ordinary, ∀ b : ℕ, upper .tetrahedron i.val b=12 := by
  intro i hi b
  fin_cases i <;> simp_all [ordinary,upper,largeSyndrome]

private theorem partition : ∀ c : Syndrome, largeSyndrome c.val=true →
    nonzero=paired c ∪ ordinary ∧ Disjoint (paired c) ordinary := by decide +kernel

private theorem members : ∀ c : Syndrome, largeSyndrome c.val=true → c=1 ∨ c=2 ∨ c=13 ∨ c=14 := by decide

private theorem pair_total (a : Syndrome → ℤ) (c : Syndrome) (hc : largeSyndrome c.val=true) :
    ∑ i∈paired c,a i = a c+(a 3+a (addCode 3 c))+(a 12+a (addCode 12 c))+
      (a 15+a (addCode 15 c)) := by
  rcases members c hc with rfl|rfl|rfl|rfl <;>
    simp (config := {decide := true}) [paired,addCode,Finset.sum_insert] <;> ring

private theorem xor_free (u v : ℕ) (hu : exceptional u=true) (hv : exceptional v=true) :
    exceptional (u ^^^ v)=false := by
  simp [exceptional,List.contains_iff_mem] at hu hv
  rcases hu with h|h|h|h|h <;> subst u <;> rcases hv with h|h|h|h|h <;> subst v <;> decide

theorem full_sum (a : Syndrome → ℤ) (b : Syndrome → ℕ)
    (inj : Set.InjOn b (nonzero : Set Syndrome))
    (bounds : ∀ i∈nonzero, a i≤upper .tetrahedron i.val (b i))
    (add : b 15 = b 3 ^^^ b 12)
    (joint : ∀ c : Syndrome, largeSyndrome c.val=true → b c=1 →
      ∀ i∈([3,12,15] : List Syndrome),
        let p := a i+a (addCode i c)
        p ≤ (if i=3 then 86 else 82) ∧ (60<p → exceptional (b i)=true)) :
    ∑ i∈nonzero,a i≤436 := by
  by_cases expensive : ∃ c : Syndrome, largeSyndrome c.val=true ∧ b c=1
  · obtain ⟨c,hc,bc⟩ := expensive
    have g3 := joint c hc bc 3 (by decide)
    have g12 := joint c hc bc 12 (by decide)
    have g15 := joint c hc bc 15 (by decide)
    dsimp at g3 g12 g15
    have impossible : ¬(exceptional (b 3)=true ∧ exceptional (b 12)=true ∧ exceptional (b 15)=true) := by
      rintro ⟨x,y,z⟩
      rw [add,xor_free _ _ x y] at z
      cases z
    have sum_pairs : a 3+a (addCode 3 c)+(a 12+a (addCode 12 c))+(a 15+a (addCode 15 c))≤228 := by
      by_contra! h
      apply impossible
      exact ⟨g3.2 (by omega),g12.2 (by omega),g15.2 (by omega)⟩
    have cs : c∈nonzero := by
      rcases members c hc with rfl|rfl|rfl|rfl <;> decide
    have high := bounds c cs
    have limit : a c≤112 := by simpa [upper,hc,bc] using high
    have cheap : ∑ i∈ordinary,a i≤96 := by
      have sub : ordinary ⊆ nonzero := by decide
      calc
        ∑ i∈ordinary,a i ≤ ∑ _i∈ordinary,(12:ℤ) :=
          sum_le_sum fun i hi => by simpa only [cheap_cap i hi] using bounds i (sub hi)
        _ = 96 := by decide
    obtain ⟨split,disj⟩ := partition c hc
    rw [split,sum_union disj,pair_total a c hc]
    omega
  · have h := one_bonus nonzero a base b 511 12 (by decide) inj
      (fun i hi => (bounds i hi).trans (base_cap i (b i) (fun both => expensive ⟨i,both⟩)))
    rw [base_sum] at h
    omega

end Levine.RankEight.Tetrahedron
