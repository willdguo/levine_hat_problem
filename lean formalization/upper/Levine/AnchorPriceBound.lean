import Levine.AnchorPriceModel

namespace Levine.AnchorPrice

open FiniteGame Finset Terminal
open scoped BigOperators Classical

set_option maxHeartbeats 900000

private theorem mean_visible {m n : ℕ} (e : Fin m ↪ Fin n) (cap : Word m → ℝ) :
    (𝔼 x : Word n,cap (fun j => x (e j)))=(𝔼 x : Word m,cap x) := by
  have H := Fintype.expect_equiv (ObservedHats.split e) (fun x => cap (fun j => x (e j)))
    (fun z => cap z.1) (fun _ => rfl)
  rw [H]
  simp only [Fintype.expect_eq_sum_div_card,Fintype.sum_prod_type,Finset.sum_const,
    Finset.card_univ,nsmul_eq_mul,← Finset.mul_sum,Fintype.card_prod,Nat.cast_mul]
  field_simp [Fintype.card_ne_zero]

/-- Combine the physical constraints on all fifteen cut rows and on
the alternative anchors. The selected label may use all hidden hats. -/
theorem Verified.of_constraints (V : Verified) {n : ℕ} (e : Fin V.hats ↪ Fin n)
    (r : Word n → Label) (B : ℝ)
    (normal : ∀ t, B ≤ 𝔼 x : Word n, (V.model.row t (fun j => x (e j)) (r x):ℝ))
    (compete : ∀ i, let A := V.model.rival i
      B+(if A.free then (8/5:ℝ) else 0) ≤ 𝔼 x : Word n,
        ((V.model.chart (fun j => x (e j)) (r x)-A.amount (fun j => x (e j)) (r x):ℤ):ℝ)) :
    B≤16/5 := by
  let m := V.model
  let vis (x : Word n) := fun j => x (e j)
  let Z (x : Word n) := (m.weighted (vis x) (r x):ℝ)
  let cap (x : Word V.hats) := (maximum 4 (tableAt _ m.coeff zeros x):ℝ)
  have norm := Finset.sum_le_sum (s:=(univ : Finset Slot)) (fun t _ =>
    mul_le_mul_of_nonneg_left (normal t) (Nat.cast_nonneg (m.normal t)))
  have rival := Finset.sum_le_sum (s:=(univ : Finset (Fin V.count))) (fun i _ =>
    mul_le_mul_of_nonneg_left (compete i) (Nat.cast_nonneg (m.rival i).weight))
  have fee (i : Fin V.count) : ((m.rival i).weight:ℝ)*(if (m.rival i).free then (8/5:ℝ) else 0) =
      (if (m.rival i).free then ((m.rival i).weight:ℝ) else 0)*(8/5) := by
    cases (m.rival i).free <;> simp
  have mix : (m.mass:ℝ)*B+(m.freeWeight:ℝ)*(8/5) ≤ 𝔼 x : Word n,Z x := by
    change (∑ t,(m.normal t:ℝ)*B) ≤ ∑ t,(m.normal t:ℝ)*(𝔼 x, (m.row t (vis x) (r x):ℝ)) at norm
    change (∑ i,((m.rival i).weight:ℝ)*(B+(if (m.rival i).free then 8/5 else 0))) ≤ ∑ i,((m.rival i).weight:ℝ)*
      (𝔼 x, ((m.chart (vis x) (r x)-(m.rival i).amount (vis x) (r x):ℤ):ℝ)) at rival
    simp only [mul_add,fee,Finset.sum_add_distrib,← Finset.sum_mul] at rival
    simp only [← Finset.sum_mul] at norm
    simp only [Z,Model.weighted,Int.cast_add,Int.cast_sum,Int.cast_mul,Int.cast_natCast,
      Finset.expect_add_distrib,Finset.expect_sum_comm,← Finset.mul_expect,Model.mass,Model.freeWeight,
      Nat.cast_add,Nat.cast_sum,Nat.cast_ite,Nat.cast_zero,add_mul]
    linarith only [norm,rival]
  have each (x : Word n) : Z x ≤ cap (vis x) := by
    dsimp [Z,cap]
    exact_mod_cast ((m.lookup_score V.weights V.coefficients (vis x) (r x)).symm.le.trans
      (lookup_le_maximum 4 _ (labelVector (r x))))
  have mono : (𝔼 x : Word n,Z x) ≤ 𝔼 x : Word n,cap (vis x) :=
    Finset.expect_le_expect (f:=Z) (g:=fun x => cap (vis x)) (fun x _ => each x)
  have H : (m.mass:ℝ)*B+(m.freeWeight:ℝ)*(8/5) ≤ (∑ x,cap x)/(wordCount V.hats:ℝ) :=
    ((mix.trans mono).trans_eq (mean_visible e cap)).trans_eq (Fintype.expect_eq_sum_div_card cap)
  have total : (∑ x,cap x)=(supportSum (List.ofFn m.coeff) zeros:ℝ) := by
    rw [supportSum_ofFn,Int.cast_sum]
  rw [total] at H
  have hm : (0:ℝ)<m.mass := by exact_mod_cast V.positive
  have card := wordCount_pos V.hats
  have hc : Fintype.card (Word V.hats)=2^V.hats := by simp [Word]
  have cost := V.bound
  change 5*supportSum (List.ofFn m.coeff) zeros ≤ (2:ℤ)^V.hats*(16*(m.mass:ℤ)+8*(m.freeWeight:ℤ)) at cost
  have realCost : 5*(supportSum (List.ofFn m.coeff) zeros:ℝ) ≤
      (wordCount V.hats:ℝ)*(16*(m.mass:ℝ)+8*(m.freeWeight:ℝ)) := by
    change 5*_ ≤ (Fintype.card (Word V.hats):ℝ)*_
    rw [hc,Nat.cast_pow]
    exact_mod_cast cost
  have raw := (div_le_div_iff_of_pos_right card).mpr realCost
  change _/(wordCount V.hats:ℝ) ≤ ((wordCount V.hats:ℝ)*_)/(wordCount V.hats:ℝ) at raw
  rw [mul_div_cancel_left₀ _ card.ne',mul_div_assoc] at raw
  change _ ≤ (supportSum (List.ofFn m.coeff) zeros:ℝ)/(wordCount V.hats:ℝ) at H
  exact le_of_mul_le_mul_left (a:=(m.mass:ℝ)) (by linarith only [H,raw]) hm

end Levine.AnchorPrice
