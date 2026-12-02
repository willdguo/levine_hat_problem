import Levine.Atlas
import Levine.SevenProductFinite

/-! A finite integer certificate lifts to the physical product of two charts.
The input list may contain every endpoint of both charts and of the eight
product witnesses. A strategy may use an arbitrary number of additional hats. -/

namespace Levine.SevenProduct

open Anchor CutSpace FiniteGame Finset
open scoped BigOperators Classical

set_option maxRecDepth 8192
set_option maxHeartbeats 1500000

structure Pricing (m : ℕ) where
  groups : ℕ
  part : Square → Fin groups
  price : Fin groups → ℕ
  edges : Square → Fin m × Fin m

def Pricing.amount {m : ℕ} (v : Pricing m) (j : Fin v.groups) (w : Word m) (i : State) : ℤ :=
  ∑ u, if v.part u=j then
    (indicator (w (v.edges u).1) - indicator (w (v.edges u).2)) * phase u i else 0

def Pricing.support {m : ℕ} (v : Pricing m) (d : ℕ) (p q : Word m → Code → ℤ)
    (j : Fin v.groups) (w : Word m) : ℤ :=
  univ.sup' univ_nonempty fun i : State =>
    16*(d:ℤ)*v.amount j w i + 7*(v.price j:ℤ)*(p w (first i)+q w (second i))

/-- Prices are recorded in units of one quarter. The whole check is integer arithmetic. -/
def Pricing.Passes {m : ℕ} (v : Pricing m) (d : ℕ) (p q : Word m → Code → ℤ) : Prop :=
  2 ≤ ∑ j, v.price j ∧
  (∑ j, (5*(∑ w, v.support d p q j w) - 224*(v.price j:ℤ)*d*inputCount m)) ≤
    256*(d:ℤ)*inputCount m

instance {m : ℕ} (v : Pricing m) (d : ℕ) (p q : Word m → Code → ℤ) :
    Decidable (v.Passes d p q) := inferInstanceAs (Decidable (_ ∧ _))

theorem Pricing.budget {m : ℕ} (v : Pricing m) {d : ℕ} (hd : 0<d)
    (p q : Word m → Code → ℤ) (H : v.Passes d p q) :
    (∑ j, (Product.mean (Word m) (fun w => (v.support d p q j w : ℝ)/(16*d)) -
      (14/5)*(v.price j:ℝ))) ≤ 16/5 := by
  have dn : 0 < (d:ℝ) := by exact_mod_cast hd
  have N : 0 < (inputCount m:ℝ) := by dsimp [inputCount]; positivity
  have term (j : Fin v.groups) :
      Product.mean (Word m) (fun w => (v.support d p q j w : ℝ)/(16*d)) - (14/5)*(v.price j:ℝ) =
      (5*(∑ w, (v.support d p q j w:ℝ))-224*(v.price j:ℝ)*d*inputCount m)/
        (80*d*inputCount m) := by
    rw [Product.mean_apply,card_words,← Finset.sum_div]
    field_simp
    ring
  simp_rw [term]
  rw [← Finset.sum_div,div_le_iff₀ (by positivity)]
  have h : (∑ j, (5*(∑ w, (v.support d p q j w:ℝ))-224*(v.price j:ℝ)*d*inputCount m)) ≤
      256*(d:ℝ)*inputCount m := by exact_mod_cast H.2
  linarith

def Pricing.PhysicalEdges {m n : ℕ} (v : Pricing m) (e : Fin m ↪ Fin n) (hn : 0<n)
    (g : Strategy n) (T : Three →ₗ[Bit] Observations n) (y z : Observations n) : Prop :=
  ∀ u, e (v.edges u).1 = head hn g (extend T (y+z)) (Product.outerPoint (AnchorPrice.threeEquiv u)) ∧
    e (v.edges u).2 = tail hn g (extend T (y+z)) (Product.outerPoint (AnchorPrice.threeEquiv u))

private theorem Pricing.group_eq {m n : ℕ} (v : Pricing m) (e : Fin m ↪ Fin n) (hn : 0<n)
    (g : Strategy n) (T : Three →ₗ[Bit] Observations n) (y z : Observations n)
    (edges : v.PhysicalEdges e hn g T y z) (j : Fin v.groups) (x : Word n) (i : State) :
    Product.groupScore (fun t => v.part (AnchorPrice.threeEquiv.symm t)) hn g T y z j x
      (Triangle.decode (first i)) (Triangle.decode (second i)) = (v.amount j (restrict e x) i : ℝ) := by
  unfold Product.groupScore
  rw [← AnchorPrice.threeEquiv.sum_comp]
  simp only [Pricing.amount, Int.cast_sum]
  apply Finset.sum_congr rfl
  intro u _
  simp only [Equiv.symm_apply_apply]
  split
  · simp only [Product.slotScore, restrict, (edges u).1, (edges u).2, phase_eq, *]
  · simp_all

/-- A successful support test builds the joint certificate needed by the atlas.
The two physical row bounds use the selector evaluated on its complete input. -/
noncomputable def Pricing.certificate {m n : ℕ} (v : Pricing m) (e : Fin m ↪ Fin n)
    (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n) (y z : Observations n)
    (edges : v.PhysicalEdges e hn g T y z) {d : ℕ} (hd : 0<d) (p q : Word m → Code → ℤ)
    (P : exterior (halfRange hn g) T y ≤ Product.mean (Word n) (fun x =>
      (p (restrict e x) (SevenPhysical.label (selectedLabel (extend T y) (g x))) : ℝ)/d))
    (Q : exterior (halfRange hn g) T z ≤ Product.mean (Word n) (fun x =>
      (q (restrict e x) (SevenPhysical.label (selectedLabel (extend T z) (g x))) : ℝ)/d))
    (test : v.Passes d p q) : JointCertificate hn g T y z where
  groups := v.groups
  part t := v.part (AnchorPrice.threeEquiv.symm t)
  p x a := (p (restrict e x) (SevenPhysical.label a) : ℝ)/d
  q x b := (q (restrict e x) (SevenPhysical.label b) : ℝ)/d
  pMax := 0
  qMax := 0
  price j := (v.price j:ℝ)/4
  cap j x := (v.support d p q j (restrict e x):ℝ)/(16*d)
  rowY := P
  rowZ := Q
  pointwise := by
    intro j x a b hab
    obtain ⟨i,rfl,rfl⟩ := states_complete a b hab
    have label (r : Code) : SevenPhysical.label (Triangle.decode r)=r :=
      Triangle.decode_injective (Triangle.decode_label _)
    have h := Finset.le_sup' (f:=fun l : State =>
      16*(d:ℤ)*v.amount j (restrict e x) l+7*(v.price j:ℤ)*
        (p (restrict e x) (first l)+q (restrict e x) (second l))) (mem_univ i)
    change _ ≤ v.support d p q j (restrict e x) at h
    have h' : 16*(d:ℝ)*(v.amount j (restrict e x) i:ℝ)+7*(v.price j:ℝ)*
        ((p (restrict e x) (first i):ℝ)+(q (restrict e x) (second i):ℝ)) ≤
        (v.support d p q j (restrict e x):ℝ) := by exact_mod_cast h
    have dn : 0 < (d:ℝ) := by exact_mod_cast hd
    simp only [v.group_eq e hn g T y z edges,Product.loss,Pi.zero_apply,zero_sub,label]
    rw [le_div_iff₀ (by positivity)]
    field_simp at *
    linarith
  weight := by
    rw [← Finset.sum_div,le_div_iff₀ (by norm_num)]
    norm_num
    exact_mod_cast (show 2 ≤ ∑ j, v.price j from test.1)
  total := by
    simp only [map_zero,zero_add]
    have hv := v.budget hd p q test
    apply le_trans (le_of_eq ?_) hv
    apply Finset.sum_congr rfl
    intro j _
    rw [mean_visible e (fun w => (v.support d p q j w:ℝ)/(16*d))]
    ring

end Levine.SevenProduct
