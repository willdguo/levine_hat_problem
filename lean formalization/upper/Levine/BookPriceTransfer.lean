import Levine.BookPairPricing

/-! A relabeling can match physical price problems even when the two displayed books have different page orders. Each coefficient below multiplies one hat bit in the integer score. -/
namespace Levine.BookPair
open Anchor CutSpace FiniteGame SevenProduct Finset
open scoped BigOperators

private def vertexDifference {n : ℕ} (v a b : Fin n) : ℤ :=
  (if a=v then 1 else 0)-(if b=v then 1 else 0)

private theorem sum_difference {n : ℕ} (w : Word n) (a b : Fin n) :
    (∑ v,indicator (w v)*vertexDifference v a b)=indicator (w a)-indicator (w b) := by
  simp [vertexDifference,Finset.sum_sub_distrib,mul_sub,mul_ite]

private def Chart.coefficient (C : Chart) (last : ℕ) (r : Code) (v : Fin (last+1)) : ℤ :=
  ∑ t : Fin 7,
    (C.weight t*character r (dir t false)*vertexDifference v (C.hat last 1) (C.hat last (2*(t.val+1)))+
    C.weight t*character r (dir t true)*vertexDifference v (C.hat last 0) (C.hat last (2*(t.val+1)+1)))

def Diagram.coefficient (D : Diagram) (i : State) (v : Fin D.count) : ℤ :=
  D.left.coefficient D.last (leftLabel i) v + D.right.coefficient D.last (rightLabel D.axis i) v

private theorem Chart.score_coefficients (C : Chart) (last : ℕ) (w : Word (last+1)) (r : Code) :
    C.score w r=∑ v,indicator (w v)*C.coefficient last r v := by
  have scale (a b : Fin (last+1)) (k : ℤ) :
      (∑ v,indicator (w v)*(k*vertexDifference v a b))=k*(indicator (w a)-indicator (w b)) := by
    simp_rw [mul_left_comm (indicator _) k]
    rw [←Finset.mul_sum,sum_difference]
  unfold Chart.score Chart.coefficient
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro t _
  simp only [mul_add,Finset.sum_add_distrib,scale]
  ring

private theorem raw_coefficients (D : Diagram) (w : Word D.count) (i : State) :
    D.raw w i=∑ v,indicator (w v)*D.coefficient i v := by
  unfold Diagram.raw Diagram.coefficient
  rw [Chart.score_coefficients,Chart.score_coefficients]
  simp only [mul_add,Finset.sum_add_distrib]
  rfl

/-- A simultaneous relabeling of input hats, score states and test-arrow slots carries every valid joint price from the second diagram to the first. -/
theorem priced_of_relabelling {D E : Diagram} (hats : Fin D.count ≃ Fin E.count)
    (slots : Square ≃ Square) (frequency : State → State)
    (rates : ∀ i v,D.coefficient i v=E.coefficient (frequency i) (hats v))
    (phases : ∀ u i,sign D.axis u i=sign E.axis (slots u) (frequency i))
    (paid : E.Priced) : D.Priced := by
  intro m input edges distinct
  let placement := hats.symm.toEmbedding.trans input
  obtain ⟨v,agrees,mass,budget⟩ := paid m placement (fun u => edges (slots.symm u)) (fun u => distinct _)
  let moved : Pricing m := ⟨v.groups,fun u => v.part (slots u),v.price,edges⟩
  refine ⟨moved,rfl,mass,le_trans ?_ budget⟩
  have rate (w : Word m) (i : State) :
      D.raw (restrict input w) i=E.raw (restrict placement w) (frequency i) := by
    rw [raw_coefficients,raw_coefficients]
    conv_rhs => rw [←hats.sum_comp]
    apply Finset.sum_congr rfl
    intro j _
    simp only [SevenProduct.restrict,placement,Function.Embedding.trans_apply,Equiv.toEmbedding_apply,Equiv.symm_apply_apply,rates]
  have amount (j : Fin v.groups) (w : Word m) (i : State) :
      D.groupAmount moved j w i=E.groupAmount v j w (frequency i) := by
    unfold Diagram.groupAmount
    conv_rhs => rw [←slots.sum_comp]
    apply Finset.sum_congr rfl
    intro u _
    simp only [moved,agrees,Equiv.symm_apply_apply,phases]
  apply Finset.sum_le_sum
  intro j _
  apply sub_le_sub_right _ _
  apply mul_le_mul_of_nonneg_left _ (by decide)
  apply Finset.sum_le_sum
  intro w _
  apply Finset.sup'_le
  intro i _
  have equality : D.groupScore input moved j w i=E.groupScore placement v j w (frequency i) := by
    unfold Diagram.groupScore
    rw [rate,amount]
  rw [equality]
  exact Finset.le_sup' (f:=E.groupScore placement v j w) (Finset.mem_univ _)

end Levine.BookPair
