import Levine.ArchiveUniformPrice

/-! The all-one price follows from a bound on the total of every
wordwise selector. An optimizing label exists for each observed word. -/

namespace Levine.RankSeven

open Anchor CutSpace QuotientBridge FiniteGame Finset
open scoped Classical BigOperators
open private weighted_word from Levine.ArchiveUniformPrice

theorem price_of_total {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (cap : ∀ f : Word n→Four→ₗ[Bit] Bit,(∑ x,∑ v,value d.first d.second f x v)≤6*(wordCount n : ℤ)) :
    VisibleCensus.priceCheck d (fun _=>1) := by
  let w := fun _ : Point => 1
  have choices (x : Word n) : ∃ t : Four,VisibleCensus.support d w x=
      (8 * ∑ v : Point,value d.first d.second (fun _=>linear t) x v : ℤ) := by
    obtain ⟨t,_,he⟩ := exists_mem_eq_sup' univ_nonempty (fun r=>∑ q,(w q : ℚ)*Levine.Catalogue.row d q x r)
    exact ⟨t,he.trans (weighted_word d x t)⟩
  choose label hlabel using choices
  let f := fun x : Word n=>linear (label x)
  have e (x : Word n) : VisibleCensus.support d w x=8*∑ v,(value d.first d.second f x v : ℚ) := by
    simpa only [Int.cast_mul,Int.cast_ofNat,Int.cast_sum,f] using hlabel x
  have ht : (∑ x : Word n,∑ v,(value d.first d.second f x v : ℚ))≤6*(wordCount n : ℚ) := by
    exact_mod_cast cap f
  refine ⟨by simp,?_⟩
  change 5*(∑ x,VisibleCensus.support d w x)≤_
  simp only [e,←Finset.mul_sum,Nat.cast_one,sum_const,card_univ,point_count,nsmul_eq_mul,mul_one,Nat.cast_ofNat]
  linarith

end Levine.RankSeven
