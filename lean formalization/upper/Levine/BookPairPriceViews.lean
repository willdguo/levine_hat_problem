import Levine.BookPairPricing

/-! Each group of arrows can use its own list of visible hats. Its
mean support depends only on the two books and the endpoints in
that group. This permits different fresh labels in different groups. -/

namespace Levine.BookPair

open Anchor CutSpace FiniteGame SevenProduct Finset
open scoped BigOperators Classical

set_option maxRecDepth 8192
set_option maxHeartbeats 1200000

/-- Relate one group on a local hat list to its physical copy. Other
groups in either partition can have arbitrary endpoints. -/
structure GroupView (D : Diagram) {k m : ℕ} (core : Fin D.count ↪ Fin k)
    (placed : Fin D.count ↪ Fin m) (e : Fin k ↪ Fin m)
    (a : Pricing k) (b : Pricing m) (i : Fin a.groups) (j : Fin b.groups) : Prop where
  core_eq : ∀ t,e (core t)=placed t
  part_eq : ∀ u,a.part u=i ↔ b.part u=j
  price_eq : a.price i=b.price j
  edges_eq : ∀ u,a.part u=i → (e (a.edges u).1,e (a.edges u).2)=b.edges u

theorem GroupView.support {D : Diagram} {k m : ℕ} {core : Fin D.count ↪ Fin k}
    {placed : Fin D.count ↪ Fin m} {e : Fin k ↪ Fin m}
    {a : Pricing k} {b : Pricing m} {i : Fin a.groups} {j : Fin b.groups}
    (G : GroupView D core placed e a b i j) (w : Word m) :
    D.groupSupport placed b j w=D.groupSupport core a i (restrict e w) := by
  have bits : restrict placed w=restrict core (restrict e w) := by
    funext t
    exact congrArg w (G.core_eq t).symm
  have amount (s : State) : D.groupAmount b j w s=D.groupAmount a i (restrict e w) s := by
    apply Finset.sum_congr rfl
    intro u _
    by_cases hu : a.part u=i
    · have edge := G.edges_eq u hu
      simp only [hu,(G.part_eq u).mp hu,if_true,←edge,SevenProduct.restrict]
    · simp only [hu,show b.part u≠j from fun h => hu ((G.part_eq u).mpr h),if_false]
  have score (s : State) : D.groupScore placed b j w s=D.groupScore core a i (restrict e w) s := by
    simp only [Diagram.groupScore,amount,G.price_eq,bits]
  unfold Diagram.groupSupport
  rw [funext score]

/-- The integer sums have the same average. The input hats outside
the local list are integrated without conditioning on a selector. -/
theorem GroupView.integral {D : Diagram} {k m : ℕ} {core : Fin D.count ↪ Fin k}
    {placed : Fin D.count ↪ Fin m} {e : Fin k ↪ Fin m}
    {a : Pricing k} {b : Pricing m} {i : Fin a.groups} {j : Fin b.groups}
    (G : GroupView D core placed e a b i j) :
    (∑ w,D.groupSupport placed b j w)*(inputCount k:ℤ)=
      (∑ x,D.groupSupport core a i x)*(inputCount m:ℤ) := by
  simp only [G.support]
  exact sum_visible e false (D.groupSupport core a i)

/-- Assemble upper bounds on individual groups. The common integer
denominator permits exact fractional contributions. -/
theorem Diagram.priceBudget_of_caps (D : Diagram) {m : ℕ} (placed : Fin D.count ↪ Fin m)
    (b : Pricing m) (den : ℤ) (pos : 0<den) (cap : Fin b.groups → ℤ)
    (mass : 2≤∑ j,b.price j) (total : (∑ j,cap j)≤1536*den)
    (groups : ∀ j,den*(5*(∑ w,D.groupSupport placed b j w)-
      1344*(b.price j:ℤ)*inputCount m) ≤ cap j*inputCount m) : D.priceBudget placed b := by
  refine ⟨mass,le_of_mul_le_mul_left ?_ pos⟩
  have combined := Finset.sum_le_sum (s:=univ) (fun j _ => groups j)
  simp only [←Finset.mul_sum,←Finset.sum_mul] at combined
  exact (combined.trans (mul_le_mul_of_nonneg_right total (Int.natCast_nonneg _))).trans_eq (by ring)

/-- A numerical allowance for a local group holds after adding any
number of hidden hats. -/
theorem GroupView.cap {D : Diagram} {k m : ℕ} {core : Fin D.count ↪ Fin k}
    {placed : Fin D.count ↪ Fin m} {e : Fin k ↪ Fin m}
    {a : Pricing k} {b : Pricing m} {i : Fin a.groups} {j : Fin b.groups}
    (G : GroupView D core placed e a b i j) (den cap : ℤ)
    (localCap : den*(5*(∑ x,D.groupSupport core a i x)-1344*(a.price i:ℤ)*inputCount k)
      ≤ cap*inputCount k) :
    den*(5*(∑ w,D.groupSupport placed b j w)-1344*(b.price j:ℤ)*inputCount m)
      ≤ cap*inputCount m := by
  have nk : (0:ℤ) < inputCount k := by unfold inputCount; positivity
  apply (le_of_mul_le_mul_right ?_ nk)
  have bounds := mul_le_mul_of_nonneg_right localCap (Int.natCast_nonneg (inputCount m))
  have avg := G.integral
  rw [G.price_eq] at bounds
  linear_combination bounds+5*den*avg

end Levine.BookPair
