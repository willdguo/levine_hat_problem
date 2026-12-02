import Levine.TriangleErrorMass

/-! Agreement of the three projected frequencies from different high
exteriors, including the fourth sign prescribed in each old class. -/

namespace Levine.Triangle

open FiniteGame Finset
open scoped BigOperators Classical

def prototype (i : Fin 3) : Word 3 := fun j => decide (j=i)

private theorem prototype_spec : ∀ i, ¬mono (prototype i) ∧ forward (prototype i)=i := by decide

def cycleLabel (reversed : Bool) (i : Fin 3) : Fin 16 := if reversed then ![7,8,0] i else ![0,8,7] i

def reverseWord (t : Word 3) : Word 3 := ![t 0,t 2,t 1]

def chartWord (reversed : Bool) (p : Word 3) : Word 3 := if reversed then flip p else p

private theorem cycle_spec : ∀ b t, ¬mono t →
    Local.target (chartWord b (if b then t else reverseWord t))=cycleLabel b (forward t) := by decide

private theorem cycle_injective : ∀ b, Function.Injective (cycleLabel b) := by decide

private theorem target_differences : ∀ a : Fin 16, a∈Price.shifts → ∀ t u : Word 3,
    (Local.target t).val ^^^ (Local.target u).val ≠ a.val := by decide

private theorem cycle_differences : ∀ a : Fin 16, a∈Price.shifts → ∀ b (i k : Fin 3),
    (cycleLabel b i).val ^^^ (cycleLabel b k).val ≠ a.val := by decide

private theorem mono_chart (b : Bool) (w : Word 3) : mono (chartWord b w) ↔ mono w :=
  (by decide : ∀ u v, mono (chartWord u v) ↔ mono v) b w

private theorem mono_permute (p : Equiv.Perm (Fin 3)) (w : Word 3) : mono (w ∘ p) ↔ mono w := by
  constructor
  · intro h
    have eq (i : Fin 3) : w i = w (p 0) := by simpa [Function.comp] using congrFun h (p.symm i)
    exact funext fun i => (eq i).trans (eq 0).symm
  · intro h
    exact funext fun i => (congrFun h (p i)).trans (congrFun h (p 0)).symm

private theorem price_sum {n : ℕ} (h : Word n → Word 3) (r : Word n → Fin 16) (a : Fin 16) :
    Price.bitErrors h r a + Price.groupErrors h r a =
      ((univ.filter fun x => Price.wrong (h x) (r x)).card:ℝ)/wordCount n := by
  unfold Price.bitErrors Price.groupErrors Price.mass
  rw [← add_div,← Finset.sum_add_distrib]
  congr 1
  trans ∑ x, if Price.wrong (h x) (r x) then (1:ℝ) else 0
  · apply Finset.sum_congr rfl
    intro x _
    by_cases H : Price.wrong (h x) (r x) <;> by_cases d : Price.difference (h x) (r x)=a.val <;> simp [H,d]
  · exact Finset.sum_boole _ _

/-- Chart data after numbering its three actual input hats. The
fourth sign and the old label are evaluations of the same physical
frequency, for every value of all auxiliary hats. -/
structure ProjectedChart {n : ℕ} {K : Type*} (ex : Fin 3 ↪ Fin n) (g : Strategy n)
    (old : Fin n → K) (y : Word n) (B : ℝ) where
  order : Equiv.Perm (Fin 3)
  reversed : Bool
  read : Word n → Fin 16
  a : Fin 16
  admissible : a∈Price.shifts
  proj : Fin 16 → K
  fourth : Fin 16 → Bool
  fiber : ∀ u v : Fin 16, proj u=proj v ↔ u=v ∨ u.val ^^^ v.val=a.val
  separates : ∀ u v, proj u=proj v → (u=v ↔ fourth u=fourth v)
  old_read : ∀ x, proj (read x)=old (g x)
  fourth_read : ∀ x, fourth (read x)=y (g x)
  prices : let h := fun x => chartWord reversed (headWord ex x ∘ order)
           let q := Price.bitErrors h read a
           let η := Price.groupErrors h read a
           q+η ≤ (3/4)*(13/4-B) ∧ q+η/4 ≤ (13/32)*(13/4-B)

variable {n : ℕ} {K : Type*} {ex : Fin 3 ↪ Fin n} {g : Strategy n} {old : Fin n → K} {y y₀ : Word n} {B B₀ : ℝ}

def ProjectedChart.ideal (C : ProjectedChart ex g old y B) (t : Word 3) := Local.target (chartWord C.reversed (t ∘ C.order))

private def mixedWords : Finset (Word 3) := univ.filter fun t => ¬mono t

private theorem ProjectedChart.close (C : ProjectedChart ex g old y B) (high : 16/5<B) :
    80*(prescriptionErrors ex mixedWords (fun t => C.proj (C.ideal t)) (fun x => old (g x))).card <
      3*wordCount n := by
  let h (x : Word n) := chartWord C.reversed (headWord ex x ∘ C.order)
  let E := univ.filter fun x => Price.wrong (h x) (C.read x)
  have small := C.prices.1
  change Price.bitErrors h C.read C.a+Price.groupErrors h C.read C.a≤_ at small
  rw [price_sum] at small
  change (E.card:ℝ)/wordCount n ≤_ at small
  have bound := (div_lt_iff₀ (wordCount_pos n)).mp (show (E.card:ℝ)/wordCount n < 3/80 by linarith)
  have eb : 80*E.card < 3*wordCount n := by exact_mod_cast (show (80:ℝ)*E.card<3*wordCount n by linarith)
  apply lt_of_le_of_lt _ eb
  apply Nat.mul_le_mul_left _ (Finset.card_le_card ?_)
  intro x hx
  simp only [prescriptionErrors,mixedWords,mem_filter,mem_univ,true_and] at hx
  apply Finset.mem_filter.mpr ⟨mem_univ _,?_⟩
  exact ⟨fun m => hx.1 ((mono_permute C.order _).mp ((mono_chart _ _).mp m)),fun eq =>
    hx.2 ((C.old_read x).symm.trans (congrArg C.proj eq))⟩

def ProjectedChart.classes (C : ProjectedChart ex g old y B) : Fin 3 ↪ K :=
  ⟨fun i => C.proj (cycleLabel C.reversed i),fun i k h => cycle_injective C.reversed
    (((C.fiber _ _).mp h).resolve_right (cycle_differences _ C.admissible C.reversed i k))⟩

/-- From a single high observation we fix the common directed quarters.
Agreement on every mixed word follows from its full 1/8 fiber and the
two strict 3/80 error bounds. -/
theorem ProjectedChart.agrees (C : ProjectedChart ex g old y B) (ref : ProjectedChart ex g old y₀ B₀)
    (high : 16/5<B) (high₀ : 16/5<B₀) (order₀ : ∀ t : Word 3, t ∘ ref.order = if ref.reversed then t else reverseWord t)
    (t : Word 3) (ht : ¬mono t) : C.proj (C.ideal t)=ref.classes (forward t) := by
  have eq := unique_prescription ex mixedWords _ _ _ (C.close high) (ref.close high₀) t
    (by simp [mixedWords,ht])
  simpa only [ProjectedChart.ideal,order₀,cycle_spec _ t ht,ProjectedChart.classes] using eq

noncomputable def outputClass (old : Fin n → K) (classes : Fin 3 ↪ K) (j : Fin n) : Option (Fin 3) :=
  if h : old j∈Set.range classes then some h.choose else none

theorem outputClass_eq (old : Fin n → K) (classes : Fin 3 ↪ K) (j : Fin n) (i : Fin 3) :
    outputClass old classes j=some i ↔ old j=classes i := by
  unfold outputClass
  split_ifs with h
  · constructor
    · intro eq
      rw [← Option.some.inj eq]
      exact h.choose_spec.symm
    · intro eq
      exact congrArg some (classes.injective (h.choose_spec.trans eq))
  · exact ⟨False.elim,fun e => False.elim (h ⟨i,e.symm⟩)⟩

def classTargets (group : Fin n → Option (Fin 3)) (z : Word 3) (j : Fin n) : Bool :=
  match group j with | none => false | some i => z i

theorem classTargets_agree (group : Fin n → Option (Fin 3)) (z : Word 3) (i : Fin 3) (j k : Fin n)
    (hj : group j=some i) (hk : group k=some i) : classTargets group z j=classTargets group z k := by
  simp [classTargets,hj,hk]

theorem ProjectedChart.physical_prices (C : ProjectedChart ex g old y B) (ref : ProjectedChart ex g old y₀ B₀)
    (high : 16/5<B) (high₀ : 16/5<B₀) (order₀ : ∀ t : Word 3, t ∘ ref.order=if ref.reversed then t else reverseWord t) :
    let group := outputClass old ref.classes
    ∃ z : Word 3,
      let q := mismatchMass (labelMass ex g group) (mismatchBits (classTargets group z) y)
      let η := ((wrongSet ex g group).card:ℝ)/wordCount n
      q+η ≤ (3/4)*(13/4-B) ∧ q+η/4 ≤ (13/32)*(13/4-B) := by
  let group := outputClass old ref.classes
  let z (i : Fin 3) := C.fourth (C.ideal (prototype i))
  let h (x : Word n) := chartWord C.reversed (headWord ex x ∘ C.order)
  refine ⟨z,?_⟩
  have eq := C.agrees ref high high₀ order₀
  have mixed (x : Word n) : mono (h x) ↔ mono (headWord ex x) := (mono_chart _ _).trans (mono_permute C.order _)
  have oldeq (x : Word n) (hm : ¬mono (h x)) : C.proj (C.read x)=C.proj (Local.target (h x)) ↔
      group (g x)=some (forward (headWord ex x)) := by
    rw [C.old_read,outputClass_eq]
    rw [← eq _ (fun m => hm ((mixed x).mpr m))]
    rfl
  have signs (x : Word n) (hm : ¬mono (h x)) (hc : group (g x)=some (forward (headWord ex x))) :
      C.fourth (C.read x)=C.fourth (Local.target (h x)) ↔ y (g x)=classTargets group z (g x) := by
    let i := forward (headWord ex x)
    have e₁ := eq (headWord ex x) (fun m => hm ((mixed x).mpr m))
    have e₂ := eq (prototype i) (prototype_spec i).1
    rw [(prototype_spec i).2] at e₂
    have E : C.ideal (headWord ex x) = C.ideal (prototype i) :=
      ((C.fiber _ _).mp (e₁.trans e₂.symm)).resolve_right
        (target_differences _ C.admissible _ _)
    change C.fourth (C.read x)=C.fourth (C.ideal (headWord ex x)) ↔ _
    rw [C.fourth_read,E]
    simp [classTargets,hc,z,i]
  obtain ⟨b₁,b₂⟩ := local_error_masses ex g group (classTargets group z) y h C.read C.a
    C.proj C.fourth C.fiber C.separates mixed oldeq signs
  have price := C.prices
  change Price.bitErrors h C.read C.a+Price.groupErrors h C.read C.a ≤ _ ∧
    Price.bitErrors h C.read C.a+Price.groupErrors h C.read C.a/4 ≤ _ at price
  simpa only [b₁,b₂] using price

end Levine.Triangle
