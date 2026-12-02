import Levine.RankEightSeven

/-! Finite exterior prices also apply directly to real stochastic
decoders. The row probabilities can be arbitrary real numbers. -/

namespace Levine.VisibleCensus

open Anchor CutSpace FiniteGame Certificate Finset
open scoped BigOperators Classical

theorem price_excludes_real {n : ℕ} (d : Levine.Catalogue.Diagram n) (w : Point→ℕ) (check : priceCheck d w)
    (p : Decoder (Word n) Four ℝ) :
    ∃ t : Point, expectation (fun _=>(wordCount n : ℝ)⁻¹) p (fun x r=>(Levine.Catalogue.row d t x r : ℝ))≤16/5 := by
  let row (t : Point) (x : Word n) (r : Four) : ℝ := Levine.Catalogue.row d t x r
  let val (t : Point) := expectation (fun _=>(wordCount n : ℝ)⁻¹) p (row t)
  let B := univ.inf' univ_nonempty val
  obtain ⟨t,_,at_t⟩ := exists_mem_eq_inf' univ_nonempty val
  refine ⟨t,?_⟩
  change val t≤16/5
  rw [←show B=val t from at_t]
  have positive : 0<∑ a,(w a : ℝ) := by exact_mod_cast check.1
  have cap (x : Word n) (r : Four) : (∑ a,(w a:ℝ)*row a x r)≤(support d w x:ℝ) := by
    dsimp [row]
    exact_mod_cast le_sup' (fun b : Four=>∑ a,(w a:ℚ)*Levine.Catalogue.row d a x b) (mem_univ r)
  have bound := weighted_exterior_le (fun _ : Word n => (wordCount n:ℝ)⁻¹) (fun _=>by positivity) p
    (fun a=>(w a:ℝ)) (fun _=>Nat.cast_nonneg _) row B (fun a=>inf'_le _ (mem_univ a))
    (fun x=>(support d w x:ℝ)) (fun _ _=>0) (fun x r=>by simpa only [add_zero] using cap x r)
  have z : expectation (fun _ : Word n=>(wordCount n:ℝ)⁻¹) p (fun _ _=>0)=0 := by simp [expectation]
  rw [z,add_zero,←Finset.mul_sum,←div_eq_inv_mul] at bound
  have valid : 5*(∑ x,(support d w x:ℝ))≤16*(wordCount n:ℝ)*(∑ a,(w a:ℝ)) := by exact_mod_cast check.2
  have upper : (∑ x,(support d w x:ℝ))/wordCount n≤(∑ a,(w a:ℝ))*(16/5) := by
    apply (div_le_iff₀ (show (0:ℝ)<wordCount n from Nat.cast_pos.mpr Fintype.card_pos)).mpr
    linarith only [valid,show (16:ℝ)*wordCount n*(∑ a,(w a:ℝ))=5*((∑ a,(w a:ℝ))*(16/5)*wordCount n) from by ring]
  exact (mul_le_mul_iff_right₀ positive).mp (bound.trans upper)

end Levine.VisibleCensus

namespace Levine.RankEight

open Anchor CutSpace FiniteGame QuotientBridge Certificate

theorem real_decoder {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (rank : Module.finrank Bit (LinearMap.range (projected d.first d.second))=8) (p : Decoder (Word n) Four ℝ) :
    ∃ t : Point, expectation (fun _=>(wordCount n : ℝ)⁻¹) p (fun x r=>(Levine.Catalogue.row d t x r : ℝ))≤16/5 :=
  VisibleCensus.price_excludes_real d (fun _=>1) (Physical.price_of_rank d rank) p

end Levine.RankEight
