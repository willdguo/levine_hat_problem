import Levine.SevenProductLedger
import Levine.SevenProductTransport
import Levine.SevenProductPartition

/-! The verified price of a group bounds its support for every physical
frequency. Uniform integration eliminates all hats outside the group. -/

namespace Levine.SevenProduct
open Anchor CutSpace FiniteGame Finset
open scoped BigOperators Classical

noncomputable def Ray.cap (r : Ray) (k : Fin 30) (w : Word (hats r.extra)) : ℝ :=
  (univ.sup' univ_nonempty (r.eval k w):ℤ)/128

theorem Ray.budget (r : Ray) (k : Fin 30) (ok : r.Supported k) :
    Product.mean _ (r.cap k) - (14/5)*(r.price:ℝ) ≤ (r.ceiling:ℝ)/1310720 := by
  have H := ok.2
  have F : 5*(2^(11-hats r.extra):ℝ)*(∑ w : Word (hats r.extra),
      (univ.sup' univ_nonempty (r.eval k w):ℤ))-1792*(r.price:ℝ)*2048 ≤ r.ceiling := by
    exact_mod_cast H
  have size : (2^(11-hats r.extra):ℝ)*2^hats r.extra=2048 := by
    exact_mod_cast (by decide : ∀ e : Extra,2^(11-hats e)*2^hats e=2048) r.extra
  rw [Product.mean_apply,card_words]
  simp only [Ray.cap,← Finset.sum_div,inputCount,Nat.cast_pow,Nat.cast_ofNat]
  let S : ℝ := ∑ w : Word (hats r.extra), (univ.sup' univ_nonempty (r.eval k w):ℤ)
  change (2^(hats r.extra):ℝ)⁻¹*(S/128)-14/5*r.price≤r.ceiling/1310720
  simp only [Int.cast_sum] at F
  change 5*(2^(11-hats r.extra):ℝ)*S-1792*r.price*2048≤r.ceiling at F
  have G := mul_le_mul_of_nonneg_right F (show (0:ℝ)≤2^hats r.extra by positivity)
  have coeff : (5*(2^(11-hats r.extra):ℝ)*S)*2^hats r.extra=10240*S := by
    calc _ = 5*((2^(11-hats r.extra):ℝ)*2^hats r.extra)*S := by ring
         _ = _ := by rw [size];ring
  rw [sub_mul,coeff] at G
  have pos : 0<(2^(hats r.extra):ℝ) := by positivity
  rw [← div_eq_inv_mul,sub_le_iff_le_add,div_le_iff₀ pos]
  linarith

theorem word_mean {n : ℕ} (c : GraphRelabel.Change) (f : Word n → ℝ) :
    Product.mean (Word n) (fun x => f (c.word x))=Product.mean (Word n) f := by
  rw [Product.mean_apply,Product.mean_apply]
  cases h : c.reverseAll
  · simp [GraphRelabel.Change.word,h]
  · simp [GraphRelabel.Change.word,h]
    exact (FiniteGame.flipEquiv n).sum_comp f

theorem Located.cap_budget {k : Fin 30} {n : ℕ} {core : Fin 7 ↪ Fin n} {edges : Square →Fin n×Fin n}
    (l : Located k core edges) (c : GraphRelabel.Change) :
    Product.mean (Word n) (fun x => l.ray.cap k (restrict l.e (c.word x))) - (14/5)*(l.ray.price:ℝ)
      ≤ (l.ray.ceiling:ℝ)/1310720 := by
  rw [word_mean c (fun x => l.ray.cap k (restrict l.e x)),mean_visible l.e]
  exact l.ray.budget k l.price

theorem Located.core_eq {k : Fin 30} {n : ℕ} {core : Fin 7 ↪ Fin n} {edges : Square →Fin n×Fin n}
    (l : Located k core edges) (i : Fin 7) : l.e (coreHat l.ray.extra i)=core i := by
  obtain ⟨j,hj,eq⟩ := l.agrees.1 i
  exact (congrArg l.e (Fin.ext hj.symm)).trans eq

theorem Located.actual_arrow {k : Fin 30} {n : ℕ} {core : Fin 7 ↪ Fin n} {edges : Square →Fin n×Fin n}
    (l : Located k core edges) (t : Term) (ht : t∈l.ray.terms) (w : Word n) (s : State) :
    l.ray.arrow t (restrict l.e w) s =
      (indicator (w (edges t.slot).1)-indicator (w (edges t.slot).2))*phase t.slot s := by
  obtain ⟨i,j,hi,hj,arr⟩ := l.agrees.2 t ht
  have here (a : Fin (hats l.ray.extra)) (z : ℕ) (h : a.val=z) : l.ray.atHat z=a := by
    subst z
    exact Fin.ext (Nat.mod_eq_of_lt a.isLt)
  simp only [Ray.arrow,restrict,here _ _ hi,here _ _ hj,sameArrow_score arr]

private theorem int_list_cast {U : Type*} (l : List U) (f : U → ℤ) :
    ((((l.map f).sum):ℤ):ℝ)=(l.map (fun x => (f x:ℝ))).sum := by
  induction l with
  | nil => simp
  | cons x l ih => simp only [List.map_cons,List.sum_cons,Int.cast_add,ih]

theorem grouped_score {k : Fin 30} {n m : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y z : Observations n) (a : GraphRelabel.Change) (s : Square → ℤ) (σ : Square ≃ Square)
    (unit : ∀ u,|s u|=1) (i j : State) (alignment : ∀ u,phase u j=s u*phase (σ u) i)
    {core : Fin 7 ↪ Fin n} (l : Located k core (fun u =>
      reorder (s u) a.reverseAll (originalEdges hn g T y z (σ u))))
    (P : Partition m) (g₀ : Fin m) (slots : P.slots g₀=locatedSlots l) (x : Word n) :
    Product.groupScore (fun u => P.part (σ.symm (AnchorPrice.threeEquiv.symm u)))
      hn g T y z g₀ x (Triangle.decode (first i)) (Triangle.decode (second i)) =
    ((l.ray.terms.map (fun t => l.ray.arrow t (restrict l.e (a.word x)) j)).sum:ℤ) := by
  let f (v : Square) := Product.slotScore hn g T y z (AnchorPrice.threeEquiv (σ v)) x
    (Triangle.decode (first i)) (Triangle.decode (second i))
  unfold Product.groupScore
  rw [← (σ.trans AnchorPrice.threeEquiv).sum_comp]
  simp only [Equiv.trans_apply,Equiv.symm_apply_apply]
  change (∑ u,if P.part u=g₀ then f u else 0)=_
  rw [P.sum_group _ f,slots,locatedSlots,List.map_map,int_list_cast]
  congr 1
  apply List.map_congr_left
  intro t ht
  rw [l.actual_arrow t ht,aligned_arrow a x _ (s t.slot) _ _ (unit t.slot) (alignment t.slot)]
  exact original_slot hn g T y z x (σ t.slot) i

end Levine.SevenProduct
