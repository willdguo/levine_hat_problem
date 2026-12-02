import Levine.ArchivePhysicalBase

/-! A diagram outside the strict quotient-distance cutoff has a concrete
price: give each of the fifteen exteriors weight one. The maximizer of
the resulting support can be chosen separately for every hat word, so
the bound applies to arbitrary randomized decoders. -/

namespace Levine.ArchivePhysical

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus Finset
open scoped BigOperators Classical

private theorem weighted_word {n : ℕ} (d : Levine.Catalogue.Diagram n) (x : Word n) (r : Four) :
    (∑ t : Point, ((1:ℕ):ℚ)*Levine.Catalogue.row d t x r) =
      (8 * ∑ v : Point, CutSpace.value d.first d.second (fun _ => linear r) x v : ℤ) := by
  let g (v : Point) := CutSpace.value d.first d.second (fun _ => linear r) x v
  have h := congrArg (fun a : ℤ => (a : ℚ)) (exterior_sum g)
  push_cast at h ⊢
  simpa [Levine.Catalogue.row,g,CutSpace.value,linear_apply] using h

theorem uniform_price_or_admissible {n : ℕ} (d : Levine.Catalogue.Diagram n) :
    VisibleCensus.priceCheck d (fun _ => 1) ∨ Admissible (LinearMap.range (projected d.first d.second)) := by
  let w := fun _ : Point => (1:ℕ)
  have choices (x : Word n) : ∃ t : Four, VisibleCensus.support d w x =
      (8 * ∑ v : Point, CutSpace.value d.first d.second (fun _ => linear t) x v : ℤ) := by
    obtain ⟨t,_,eq⟩ := exists_mem_eq_sup' univ_nonempty (fun r=>∑ q, (w q : ℚ)*Levine.Catalogue.row d q x r)
    exact ⟨t,eq.trans (weighted_word d x t)⟩
  choose label hlabel using choices
  let f := fun x : Word n => linear (label x)
  let total := ∑ x : Word n, ∑ v, CutSpace.value d.first d.second f x v
  by_cases small : total≤6*(wordCount n : ℤ)
  · left
    refine ⟨by simp [point_count],?_⟩
    have he (x : Word n) : VisibleCensus.support d w x = 8 * (∑ v, (CutSpace.value d.first d.second f x v : ℚ)) := by
      simpa only [Int.cast_mul,Int.cast_ofNat,Int.cast_sum,f] using hlabel x
    change 5*(∑ x,VisibleCensus.support d w x)≤_
    simp only [he,←Finset.mul_sum]
    have ht : (∑ x : Word n, ∑ v, (CutSpace.value d.first d.second f x v : ℚ))≤6*(wordCount n : ℚ) := by exact_mod_cast small
    simp only [Nat.cast_one,sum_const,card_univ,point_count,nsmul_eq_mul,mul_one,Nat.cast_ofNat]
    linarith
  · right
    have types := active_size_le d.first d.second
    have hs := total_le_hits d.first d.second f
    have hl := sum_le_sum (s:=univ) (fun x (_ : x∈(univ : Finset (Word n))) => leader_le (active d.first d.second x))
    simp only [sum_sub_distrib,sum_add_distrib,sum_const,card_univ,nsmul_eq_mul,← Finset.mul_sum] at hl
    have hd : 2*(∑ x,leader (active d.first d.second x)) < 7*(wordCount n : ℤ) := by
      change ¬(∑ x, ∑ v,CutSpace.value d.first d.second f x v)≤6*(Fintype.card (Word n) : ℤ) at small
      change _ < 7*(Fintype.card (Word n) : ℤ)
      linarith
    have h : 2*rangeSum (projected d.first d.second) Quotient.leader <
        7*(Nat.card (LinearMap.range (projected d.first d.second)) : ℤ) := by
      simpa only [section_leader_eq] using quotient_screen_of_distance d.first d.second hd
    unfold QuotientBridge.rangeSum at h
    unfold Admissible mass
    have transfer (S : Space) (a b : Fintype ↥S)
        (h : 2*(∑ q∈@univ ↥S a, Quotient.leader q.val)<7*(Nat.card S : ℤ)) :
        2*(∑ q∈@univ ↥S b,Quotient.leader q.val)<7*(Nat.card S : ℤ) := by
      cases Subsingleton.elim a b; exact h
    exact transfer _ _ _ h

end Levine.ArchivePhysical
