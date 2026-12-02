import Levine.TriangleMasses

/-! Each directed mixed quarter occupies exactly 1/4 of the original
cube. Deleting the total wrong mass still leaves a representative in
every class whenever the residual budget is below that remainder. -/

namespace Levine.Triangle

open FiniteGame Finset
open scoped BigOperators Classical

noncomputable def directedQuarter {n : ℕ} (ex : Fin 3 ↪ Fin n) (i : Fin 3) :=
  (univ : Finset (Word n)).filter fun x => ¬ mono (headWord ex x) ∧ forward (headWord ex x)=i

theorem directedQuarter_count {n : ℕ} (ex : Fin 3 ↪ Fin n) (i : Fin 3) :
    4*(directedQuarter ex i).card = wordCount n := by
  have h := head_sum ex (fun p => if ¬ mono p ∧ forward p=i then (1:ℤ) else 0)
  have count : ∀ i : Fin 3, (∑ p : Word 3, if ¬ mono p ∧ forward p=i then (1:ℤ) else 0)=2 := by decide
  rw [count] at h
  simp only [Finset.sum_boole] at h
  have e : 4*((directedQuarter ex i).card:ℤ) = Fintype.card (Word n) := by
    change _ = (Fintype.card (Word n):ℤ)
    unfold directedQuarter
    linarith
  exact_mod_cast e

theorem labelMass_nonneg {n : ℕ} (ex : Fin 3 ↪ Fin n) (g : Strategy n) (group : Fin n → Option (Fin 3))
    (j : Fin n) : 0 ≤ labelMass ex g group j := by unfold labelMass; positivity

theorem positive_label_class {n : ℕ} (ex : Fin 3 ↪ Fin n) (g : Strategy n) (group : Fin n → Option (Fin 3))
    (j : Fin n) (h : 0 < labelMass ex g group j) : ∃ i, group j=some i := by
  by_contra! none
  have empty : labelEvent ex g group j=∅ := by
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro x hx
    simp only [labelEvent,rightSet,mem_filter,mem_univ,true_and] at hx
    exact none _ ((congrArg group hx.2).symm.trans hx.1.2)
  simp [labelMass,empty] at h

theorem class_mass_lower {n : ℕ} (ex : Fin 3 ↪ Fin n) (g : Strategy n) (group : Fin n → Option (Fin 3))
    (i : Fin 3) : 1/4-((wrongSet ex g group).card:ℝ)/wordCount n ≤
      ∑ j ∈ ((univ : Finset (Fin n)).filter fun j => group j=some i), labelMass ex g group j := by
  let J := (univ : Finset (Fin n)).filter fun j => group j=some i
  have point (x : Word n) : (if x∈directedQuarter ex i then (1:ℕ) else 0) ≤
      (if x∈wrongSet ex g group then 1 else 0)+∑ j ∈ J, if x∈labelEvent ex g group j then 1 else 0 := by
    by_cases hx : x∈directedQuarter ex i
    · have hi := (Finset.mem_filter.mp hx).2
      rw [if_pos hx]
      by_cases bad : x∈wrongSet ex g group
      · simp [bad]
      · have good : group (g x)=some (forward (headWord ex x)) := by
          by_contra h
          exact bad (by simp [wrongSet,hi.1,h])
        have member : g x∈J := by simp [J,good,hi.2]
        have ev : x∈labelEvent ex g group (g x) := by simp [labelEvent,rightSet,hi.1,good]
        have one := Finset.single_le_sum (s:=J) (f:=fun j => if x∈labelEvent ex g group j then 1 else 0)
          (fun _ _ => Nat.zero_le _) member
        simpa [bad,ev] using one
    · simp [hx]
  have H := Finset.sum_le_sum (s := (univ : Finset (Word n))) (fun x _ => point x)
  rw [Finset.sum_add_distrib, Finset.sum_comm] at H
  simp only [Finset.sum_boole, Finset.filter_mem_eq_inter, Finset.univ_inter] at H
  have H' : ((directedQuarter ex i).card:ℝ) ≤ ((wrongSet ex g group).card:ℝ) + ∑ j ∈ J, ((labelEvent ex g group j).card:ℝ) := by
    exact_mod_cast H
  have Q : 4*((directedQuarter ex i).card:ℝ) = wordCount n := by exact_mod_cast directedQuarter_count ex i
  change _ ≤ ∑ j ∈ J, labelMass ex g group j
  simp only [labelMass, ← Finset.sum_div]
  apply (le_div_iff₀ (wordCount_pos n)).mpr
  have cancel : (1/4-((wrongSet ex g group).card:ℝ)/wordCount n)*wordCount n =
      (wordCount n:ℝ)/4-((wrongSet ex g group).card:ℝ) := by field_simp [ne_of_gt (wordCount_pos n)]
  rw [cancel]
  linarith

end Levine.Triangle
