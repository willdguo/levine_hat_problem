import Levine.ProductDeficit
import Levine.SevenProductPrice

/-! The search for the book-product inequality uses ordered edges with
distinct endpoints. Ties in the finite game's best response still allow
such witnesses because either of two equally good hats gives the same
physical mean. -/

namespace Levine.SevenProduct

open Anchor CutSpace FiniteGame Finset
open scoped BigOperators Classical

theorem Pricing.deficit_of_mean {m n : ℕ} (v : Pricing m) (e : Fin m ↪ Fin n)
    {d : ℕ} (hd : 0<d) (p q : Word m → Code → ℤ) (state : Word n → State)
    (Y Z YZ : ℝ) (hy : 16/5<Y) (hz : 16/5<Z)
    (hY : Y ≤ Product.mean (Word n) (fun x => (p (restrict e x) (first (state x)) : ℝ)/d))
    (hZ : Z ≤ Product.mean (Word n) (fun x => (q (restrict e x) (second (state x)) : ℝ)/d))
    (hp : YZ = ∑ j, Product.mean (Word n) (fun x => (v.amount j (restrict e x) (state x) : ℝ)))
    (test : v.Passes d p q) : (7/8)*((Y-16/5)+(Z-16/5)) ≤ 16/5-YZ := by
  let P := fun x i => (p (restrict e x) (first i) : ℝ)/d
  let Q := fun x i => (q (restrict e x) (second i) : ℝ)/d
  let A := fun j x i (_ : State) => (v.amount j (restrict e x) i : ℝ)
  let cap := fun j x => (v.support d p q j (restrict e x) : ℝ)/(16*d)
  apply Product.deficit_of_joint_prices (fun a b : State => a=b) state state (fun _ => rfl)
    P Q 0 0 A (fun j => (v.price j : ℝ)/4) cap (16/5) Y Z YZ hy hz hY hZ hp
  · rintro j x i _ rfl
    have h := Finset.le_sup' (f:=fun l : State => 16*(d:ℤ)*v.amount j (restrict e x) l+
      7*(v.price j:ℤ)*(p (restrict e x) (first l)+q (restrict e x) (second l))) (mem_univ i)
    change _ ≤ v.support d p q j (restrict e x) at h
    have hr : 16*(d:ℝ)*(v.amount j (restrict e x) i:ℝ)+7*(v.price j:ℝ)*
      ((p (restrict e x) (first i):ℝ)+(q (restrict e x) (second i):ℝ)) ≤
      (v.support d p q j (restrict e x):ℝ) := by exact_mod_cast h
    have dn : 0 < (d:ℝ) := by exact_mod_cast hd
    dsimp only [A,P,Q,Product.loss,Pi.zero_apply,cap]
    rw [le_div_iff₀ (by positivity)]
    field_simp at *
    linarith
  · rw [← sum_div,le_div_iff₀ (by norm_num)]
    norm_num
    exact_mod_cast test.1
  · simp only [map_zero,zero_add]
    apply le_trans (le_of_eq ?_) (v.budget hd p q test)
    apply sum_congr rfl
    intro j _
    dsimp only [cap]
    rw [mean_visible e (fun w => (v.support d p q j w:ℝ)/(16*d))]
    ring

private noncomputable def actualState {n : ℕ} (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) (y z : Observations n) (x : Word n) : State :=
  (states_complete _ _ (Product.actual_compatible T y z (g x))).choose

private theorem actualState_spec {n : ℕ} (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) (y z : Observations n) (x : Word n) :
    let i := actualState g T y z x
    Triangle.decode (first i) = selectedLabel (extend T y) (g x) ∧
    Triangle.decode (second i) = selectedLabel (extend T z) (g x) :=
  (states_complete _ _ (Product.actual_compatible T y z (g x))).choose_spec

theorem Pricing.ordered_certificate {m n : ℕ} (v : Pricing m) (e : Fin m ↪ Fin n)
    (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n) (y z : Observations n)
    (edges : ∀ u, let S := extend T (y+z); let t := Product.outerPoint (AnchorPrice.threeEquiv u)
      e (v.edges u).1=OrderedChart.head hn g S t ∧ e (v.edges u).2=OrderedChart.tail hn g S t)
    {d : ℕ} (hd : 0<d) (p q : Word m → Code → ℤ)
    (hy : 16/5 < exterior (halfRange hn g) T y) (hz : 16/5 < exterior (halfRange hn g) T z)
    (hY : exterior (halfRange hn g) T y ≤ Product.mean (Word n) (fun x =>
      (p (restrict e x) (SevenPhysical.label (selectedLabel (extend T y) (g x))) : ℝ)/d))
    (hZ : exterior (halfRange hn g) T z ≤ Product.mean (Word n) (fun x =>
      (q (restrict e x) (SevenPhysical.label (selectedLabel (extend T z) (g x))) : ℝ)/d))
    (test : v.Passes d p q) : Nonempty (JointCertificate hn g T y z) := by
  let I := actualState g T y z
  let S := extend T (y+z)
  let atom := fun u (x : Word n) => ((indicator (x (e (v.edges u).1))-
    indicator (x (e (v.edges u).2)))*phase u (I x) : ℤ)
  have spec := actualState_spec g T y z
  have enc (a : Code) : SevenPhysical.label (Triangle.decode a)=a :=
    Triangle.decode_injective (Triangle.decode_label _)
  have yr (x) : first (I x)=SevenPhysical.label (selectedLabel (extend T y) (g x)) :=
    (enc _).symm.trans (congrArg _ (spec x).1)
  have zr (x) : second (I x)=SevenPhysical.label (selectedLabel (extend T z) (g x)) :=
    (enc _).symm.trans (congrArg _ (spec x).2)
  have each (u : Square) : halfRange hn g (T (AnchorPrice.threeEquiv u)+(y+z)) =
      Product.mean (Word n) (fun x => (atom u x:ℝ)) := by
    let t := Product.outerPoint (AnchorPrice.threeEquiv u)
    have eqT : S t.val=T (AnchorPrice.threeEquiv u)+(y+z) := by simp [S,t,Product.outerPoint,extend]
    rw [← eqT,OrderedChart.range_eq hn g S t,Product.mean_apply,div_eq_inv_mul,Int.cast_sum]
    congr 1
    apply sum_congr rfl
    intro x _
    simp only [atom, (edges u).1, (edges u).2, phase_eq, I, (spec x).1, (spec x).2,
      Product.actual_product_sign, value, S, t, Product.outerPoint]
  apply JointCertificate.of_deficit
  apply v.deficit_of_mean e hd p q I _ _ _ hy hz (by simpa only [yr] using hY)
    (by simpa only [zr] using hZ) _ test
  calc exterior (halfRange hn g) T (y+z) =
        ∑ u : Square, halfRange hn g (T (AnchorPrice.threeEquiv u)+(y+z)) :=
        (AnchorPrice.threeEquiv.sum_comp _).symm
    _ = ∑ u, Product.mean (Word n) (fun x => (atom u x:ℝ)) := sum_congr rfl (fun u _ => each u)
    _ = _ := by
      rw [←Product.group_means v.part (fun u x => (atom u x:ℝ))]
      simp only [Pricing.amount, Int.cast_sum, Int.cast_ite, Int.cast_zero, atom, restrict]

end Levine.SevenProduct
