import Levine.CorePair
import Levine.GraphRankOneUnsigned

/-! A joint price can be certified on a subset of sign assignments.
At every omitted assignment the loss from using a common label is
nonnegative. All signs on a single graph still have the uniform law. -/

namespace Levine.CorePrices

open Anchor CutSpace FiniteGame GraphRelabel OldProfile SevenProduct Terminal Finset
open scoped BigOperators Classical

def Dual.cap {k : Fin 10} (d : Dual k) (w : Word (coreScreen k).size) : ℤ :=
  maximum 4 (tableAt _ d.m.coeff zeros w)

def Dual.readCap {k : Fin 10} (d : Dual k) {m : ℕ} (q : Gauge)
    (a : Fin (coreScreen k).size → Fin m) (x : Word m) : ℤ :=
  d.cap (fun t => if q.complement then !(x (a t)) else x (a t))

theorem Dual.read_le {k : Fin 10} (d : Dual k) {m : ℕ} (q : Gauge)
    (a : Fin (coreScreen k).size → Fin m) (w : Word m) (s : Code) :
    d.readScore q a w s ≤ d.readCap q a w := d.wordwise _ _

theorem Dual.cap_total {k : Fin 10} (d : Dual k) {m : ℕ} (q : Gauge)
    (a : Fin (coreScreen k).size → Fin m) (ha : Function.Injective a) :
    (d.den:ℤ)*(∑ w : Word m, d.readCap q a w) =
      (d.num:ℤ)*d.m.normalWeight*inputCount m := by
  let c (w : Word (coreScreen k).size) : ℝ := d.cap w
  let e : Fin (coreScreen k).size ↪ Fin m := ⟨a,ha⟩
  have H := mean_visible e (fun w => if q.complement then c (flip w) else c w)
  have flipID : Product.mean _ (fun w => c (flip w))=Product.mean _ c := by
    simp only [mean_expect]
    exact Fintype.expect_equiv (flipEquiv _) _ _ (fun _ => rfl)
  have lift : Product.mean (Word m) (fun w => (d.readCap q a w:ℝ))=Product.mean _ c := by
    cases b : q.complement
    · simpa [b,Dual.readCap,c,SevenProduct.restrict,e] using H
    · simpa [b,Dual.readCap,c,SevenProduct.restrict,e,FiniteGame.flip] using H.trans (by simpa only [b,if_true] using flipID)
  have caps : (∑ w, d.cap w)=supportSum (List.ofFn d.m.coeff) zeros :=
    (supportSum_ofFn d.m.coeff zeros).symm
  have total := d.total
  rw [←caps] at total
  have totalR : (d.den:ℝ)*(∑ w, (d.cap w:ℝ))=
      (d.num:ℝ)*(inputCount (coreScreen k).size:ℝ)*d.m.normalWeight := by
    unfold inputCount
    exact_mod_cast total
  simp only [mean_expect,Fintype.expect_eq_sum_div_card,c,card_words] at lift
  have pos (t : ℕ) : (0:ℝ) < inputCount t := by dsimp [inputCount]; positivity
  have cross := (div_eq_div_iff (pos _).ne' (pos _).ne').mp lift
  have final : (d.den:ℝ)*(∑ w, (d.readCap q a w:ℝ))=
      (d.num:ℝ)*d.m.normalWeight*inputCount m := by
    apply (mul_right_cancel₀ (pos (coreScreen k).size).ne')
    calc
      _ = (d.den:ℝ)*((∑ w, (d.readCap q a w:ℝ))*inputCount (coreScreen k).size) := by ring
      _ = _ := by rw [cross]; linear_combination (inputCount m:ℝ)*totalR
  exact_mod_cast final

/-- The integer gaps need only be witnessed at distinct inputs. -/
theorem incompatible_of_samples {m d t : ℕ} (p q : Word m → Code → ℤ)
    (U V : Word m → ℤ) (hp : ∀ w s,p w s≤U w) (hq : ∀ w s,q w s≤V w)
    (words : Fin t ↪ Word m) (loss : Fin t → ℕ)
    (hits : ∀ j i,(loss j:ℤ)≤U (words j)+V (words j)-p (words j) (first i)-q (words j) (second i))
    (total : 5*((∑ w,U w)+(∑ w,V w)-(∑ j,(loss j:ℤ))) ≤ 32*(d:ℤ)*inputCount m) :
    Incompatible d p q := by
  let gap (w : Word m) := U w+V w-jointTop p q w
  have pos (w : Word m) : 0≤gap w := sub_nonneg.mpr (Finset.sup'_le _ _
    (fun i _ => add_le_add (hp w _) (hq w _)))
  have sample (j : Fin t) : (loss j:ℤ)≤gap (words j) := by
    have h : jointTop p q (words j) ≤ U (words j)+V (words j)-loss j := by
      apply Finset.sup'_le
      intro i _
      have hh := hits j i
      omega
    dsimp only [gap]
    omega
  have h₁ := Finset.sum_le_sum (s:=univ) (fun j _ => sample j)
  have h₂ := Finset.sum_le_sum_of_subset_of_nonneg (subset_univ (univ.image words))
    (fun w _ _ => pos w)
  rw [Finset.sum_image (fun _ _ _ _ h => words.injective h)] at h₂
  have h := h₁.trans h₂
  simp only [gap,sum_sub_distrib,sum_add_distrib] at h
  unfold Incompatible
  omega

end Levine.CorePrices
