import Levine.Atlas
import Levine.SevenProductFinite

/-! The product branch can be finished by proving its numerical deficit
directly. This permits the integer search to use any ordered pair of
maximizing and minimizing hats when a physical score is tied. -/

namespace Levine.JointCertificate

open Anchor FiniteGame Finset
open scoped BigOperators Classical

private theorem mean_constant {X : Type*} [Fintype X] [Nonempty X] (c : ℝ) :
    Product.mean X (fun _ => c) = c := by
  rw [SevenProduct.mean_expect]
  simp

/-- A direct bound on the actual exterior scores supplies a joint
certificate. Competing labels get a penalty large enough to cover
their pointwise advantage over the actual pair of output labels. -/
theorem of_deficit {n : ℕ} (hn : 0<n) (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) (y z : Observations n)
    (h : (7/8)*((exterior (halfRange hn g) T y-16/5)+(exterior (halfRange hn g) T z-16/5)) ≤
      16/5-exterior (halfRange hn g) T (y+z)) :
    Nonempty (JointCertificate hn g T y z) := by
  classical
  letI : Finite Product.Label := Finite.of_surjective Triangle.decode
    (fun a => ⟨SevenPhysical.label a,Triangle.decode_label a⟩)
  letI := Fintype.ofFinite Product.Label
  let r := fun x : Word n => selectedLabel (extend T y) (g x)
  let s := fun x : Word n => selectedLabel (extend T z) (g x)
  let byVal := exterior (halfRange hn g) T y
  let bzVal := exterior (halfRange hn g) T z
  let Z := fun x a b => ∑ u, Product.slotScore hn g T y z u x a b
  let actual := fun x => Z x (r x) (s x)
  let gain := fun x (v : Product.Label × Product.Label) => Z x v.1 v.2 - actual x
  let penalty := fun x => max 0 (univ.sup' univ_nonempty (gain x))
  have nonneg (x) : 0 ≤ penalty x := le_max_left ..
  have upper (x a b) : Z x a b - actual x ≤ penalty x :=
    (le_sup' (f:=gain x) (mem_univ (a,b))).trans (le_max_right ..)
  let p := fun x a => if a=r x then byVal else byVal-2*penalty x
  let q := fun x a => if a=s x then bzVal else bzVal-2*penalty x
  have total : Product.mean (Word n) actual = exterior (halfRange hn g) T (y+z) := by
    rw [Product.actual_product_exterior hn g T y z]
    simp only [actual,Z,r,s,Product.mean_apply,← mul_sum]
    rw [sum_comm]
  refine ⟨{ groups := 1, part := fun _ => 0, p := p, q := q,
            pMax := fun _ => byVal, qMax := fun _ => bzVal,
            price := fun _ => 1/2, cap := fun _ => actual,
            rowY := ?_, rowZ := ?_, pointwise := ?_, weight := ?_, total := ?_ }⟩
  · simp [p,r,mean_constant,byVal]
  · simp [q,s,mean_constant,bzVal]
  · intro i x a b _
    have hi : i=0 := Subsingleton.elim _ _
    subst i
    have low := nonneg x
    have bound := upper x a b
    change Product.groupScore (fun _ => (0:Fin 1)) hn g T y z 0 x a b -
      (1/2)*Product.loss p q (fun _ => byVal) (fun _ => bzVal) x a b ≤ actual x
    simp only [Product.groupScore, if_true]
    change Z x a b - (1/2)*Product.loss p q _ _ x a b ≤ actual x
    by_cases ha : a=r x <;> by_cases hb : b=s x
    · subst a; subst b
      simp [Product.loss,p,q,actual]
    all_goals
      simp only [Product.loss,p,q,ha,hb,if_true,if_false] at bound ⊢
      linarith only [bound,low]
  · simp [Fin.sum_univ_one]
  · simp only [Fin.sum_univ_one,mean_constant,total]
    dsimp only [byVal,bzVal]
    linarith

end Levine.JointCertificate
