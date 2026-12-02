import Levine.RankSevenTotalPrice
import Levine.WeightedCuts

/-! Direct exterior prices from antipodal bounds on the physical cut space. -/

namespace Levine.RankSeven

open Anchor CutSpace QuotientBridge FiniteGame WeightedCuts Finset
open scoped Classical BigOperators
open private weighted paired from Levine.WeightedCuts
set_option maxHeartbeats 2000000

theorem price_cut {n : ℕ} (d : Levine.Catalogue.Diagram n) (w : Point→ℕ)
    (pos : 0<∑ t,w t) (cap : (Point→Bool)→ℤ)
    (bound : ∀ x a b,hitsAt w d.first d.second x a-hitsAt w d.first d.second x b≤cap (active d.first d.second x))
    (small : 5*rangeSum (cutMap d.first d.second) (fun c=>cap (bits c)) ≤
      16*(Nat.card (LinearMap.range (cutMap d.first d.second)):ℤ)*(∑ t,(w t:ℤ))) :
    VisibleCensus.priceCheck d w := by
  have atWord (x : Word n) (r : Four) :
      (∑ t,(w t : ℚ)*Levine.Catalogue.row d t x r)=
      (weighted w d.first d.second (fun _=>linear r) x : ℚ) := by
    let v := fun p=>value d.first d.second (fun _=>linear r) x p
    have h := congrArg (fun s:ℤ=>(s:ℚ)) (Certificate.sum_exterior_weights
      (fun t : Point=>(w t:ℤ)) (fun t p=>member t.val p) v)
    push_cast at h ⊢
    simpa [weighted,edgeWeight,v,value,linear_apply,Levine.Catalogue.row] using h
  have choices (x : Word n) : ∃r : Four,VisibleCensus.support d w x=
      (weighted w d.first d.second (fun _=>linear r) x : ℚ) := by
    obtain ⟨r,_,e⟩ := exists_mem_eq_sup' univ_nonempty (fun r=>∑ t,(w t:ℚ)*Levine.Catalogue.row d t x r)
    exact ⟨r,e.trans (atWord x r)⟩
  choose label chosen using choices
  let f := fun x=>linear (label x)
  have pair (x) : weighted w d.first d.second f x+weighted w d.first d.second f (flip x)≤
      2*cap (active d.first d.second x) := by
    obtain ⟨a,b,e⟩ := paired w d.first d.second f x
    rw [e];exact mul_le_mul_of_nonneg_left (bound x a b) (by decide)
  have total := sum_le_sum (s:=univ) (fun x _=>pair x)
  rw [sum_add_distrib,sum_flip,←Finset.mul_sum] at total
  let F := cutMap d.first d.second
  have law := uniform_image_sum F (fun c=>cap (bits c))
  change (∑ x,cap (bits (cutMap d.first d.second x)))=_ at law
  simp_rw [bits_cutMap] at law
  rw [Equiv.sum_comp (physicalWord n) (fun x=>cap (active d.first d.second x))] at law
  have sizes := uniform_image_sum F (fun _=>(1:ℤ))
  simp only [QuotientBridge.rangeSum,sum_const,card_univ,nsmul_eq_mul,mul_one,←Nat.card_eq_fintype_card] at sizes
  have card : (wordCount n : ℤ)=(Nat.card (LinearMap.ker F) : ℤ)*Nat.card (LinearMap.range F) := by
    simpa only [Nat.card_eq_fintype_card,observation_count] using sizes
  let weightSum := ∑ t,(w t:ℤ)
  let K : ℤ := Nat.card (LinearMap.ker F)
  let R : ℤ := Nat.card (LinearMap.range F)
  let mean := QuotientBridge.rangeSum F (fun c=>cap (bits c))
  have scaled : K*(5*mean)≤K*(16*R*weightSum) :=
    mul_le_mul_of_nonneg_left small (Int.natCast_nonneg _)
  have final : 5*(∑ x,weighted w d.first d.second f x)≤16*(wordCount n:ℤ)*(∑ t,(w t:ℤ)) := by
    calc 5*(∑ x,weighted w d.first d.second f x) ≤ 5*(∑ x,cap (active d.first d.second x)) := by linarith only [total]
         _ = 5*(K*mean) := congrArg (fun a:ℤ=>5*a) law
         _ = K*(5*mean) := by ring
         _ ≤ K*(16*R*weightSum) := scaled
         _ = 16*(wordCount n:ℤ)*weightSum := by rw [card];change K*(16*R*weightSum)=16*(K*R)*weightSum;ring
  refine ⟨pos,?_⟩
  have e (x) : VisibleCensus.support d w x=(weighted w d.first d.second f x:ℚ) := chosen x
  simp only [e]
  exact_mod_cast final

end Levine.RankSeven
