import Levine.FiveHatThirdJointTables
import Levine.FiveHatJointPhysical

/-! Compatibility tests for two five-hat seeds. A selector may inspect
every one of its hidden hats. Equality of the two reported old frequencies
is the only constraint imposed on its pair of full frequencies. -/

namespace Levine.FiveHats.Third.Mixed

open FiniteGame Finset Certificate
open Joint (Cuts count sixCode Law uniform)
open Distinct (Label)
open Exclusions (Slot)
open scoped BigOperators

def exteriorMean (q : Pair) (p : Law) (right : Bool) (t : Slot) : ℚ :=
  expectation uniform p (fun x r => if right then (q.right.score q.fresh t x r.2 : ℚ)
    else (q.left.score false t x r.1 : ℚ))

private def term (q : Pair) (o : Option (Bool × Slot)) (x : Word 6) (r : Label × Label) : ℤ :=
  match o with
  | none => 0
  | some (false,t) => q.left.score false t x r.1
  | some (true,t) => q.right.score q.fresh t x r.2

private theorem lower_selected (q : Pair) (p : Law) (c : Cuts)
    (hb : ∀ s t, 16/5 ≤ exteriorMean q p s t) :
    (count c : ℚ) * (16/5) ≤ expectation uniform p (fun x r => (q.selected c x r.1 r.2 : ℚ)) := by
  have he : expectation uniform p (fun x r => (q.selected c x r.1 r.2 : ℚ)) =
      ∑ i, expectation uniform p (fun x r => (term q (c i) x r : ℚ)) := by
    simp only [Pair.selected, Int.cast_sum]
    exact expectation_sum uniform p (fun i x r => (term q (c i) x r : ℚ))
  rw [he, count, Int.cast_sum, Finset.sum_mul]
  apply sum_le_sum
  intro i _
  cases hc : c i with
  | none => simp [term, expectation]
  | some o =>
    obtain ⟨side,j⟩ := o
    cases side
    · simpa [term, exteriorMean] using hb false j
    · simpa [term, exteriorMean] using hb true j

/-- All 224 signed identifications with the third graph as base, including the possible
fresh physical hat, obey this implication. Both charts use one joint
conditional law on their two four-bit characters. -/
theorem aligned_of_shared_law (C : Checked.Checks) (k : Checked.Case) (p : Law)
    (hshared : ∀ x r, p.mass x r ≠ 0 → (Checked.pair k).sameOld r.1 r.2)
    (hcuts : ∀ s t, 16/5 ≤ exteriorMean (Checked.pair k) p s t) : (Checked.pair k).Aligned := by
  by_cases hk : Checked.retained k = true
  · exact C.aligned hk
  have hn : Checked.retained k = false := Bool.eq_false_of_not_eq_true hk
  let q := Checked.pair k
  let c := Checked.cuts k
  let m := Checked.model k
  let cap := fun x : Word 6 => (Checked.modelCap m (sixCode (C.transform k x)) : ℚ)
  have hh : expectation uniform p (fun x r => (q.selected c x r.1 r.2 : ℚ)) ≤
      expectation uniform p (fun x _ => cap x) := by
    apply sum_le_sum
    intro x _
    apply mul_le_mul_of_nonneg_left _ (by norm_num [uniform])
    apply sum_le_sum
    intro r _
    by_cases hz : p.mass x r = 0
    · simp [hz]
    · apply mul_le_mul_of_nonneg_left _ (p.nonneg x r)
      change (((Checked.pair k).selected (Checked.cuts k) x r.1 r.2 : ℤ) : ℚ) ≤
        (Checked.modelCap (Checked.model k) (sixCode (C.transform k x)) : ℚ)
      exact_mod_cast C.selected_le k hn x r.1 r.2 (hshared x r hz)
  have perm := ((C.transform k).trans sixCode).sum_comp (fun z => (Checked.modelCap m z : ℚ))
  have capsum : (∑ x, cap x) = ∑ z, (Checked.modelCap m z : ℚ) := perm
  rw [expectation_left] at hh
  simp only [uniform, ← Finset.mul_sum, capsum] at hh
  have lo := (lower_selected q p c hcuts).trans hh
  have ar : count c = Checked.modelCount m := (C.cases k).2.2.2 hn
  rw [ar] at lo
  have hi : (5 : ℚ) * (∑ z, (Checked.modelCap m z : ℚ)) < 64 * 16 * (Checked.modelCount m : ℚ) :=
    by exact_mod_cast (C.support m).2.2
  exfalso
  linarith

/-- Both full frequencies are read from the very same selected output
hat. The selector sees the union hats and an arbitrary finite hidden
input. Its output range may contain many hats of the same frequency. -/
theorem physical_alignment {H L : Type*} [Fintype H] [Nonempty H] (C : Checked.Checks)
    (k : Checked.Case) (choose : Word 6 → H → L) (left right : L → Label)
    (hshared : ∀ l, (Checked.pair k).sameOld (left l) (right l))
    (hcuts : ∀ (s : Bool) (t : Slot), (16/5 : ℚ) ≤ ∑ x : Word 6, uniform x * ∑ h : H,
      (Fintype.card H : ℚ)⁻¹ * (if s then ((Checked.pair k).right.score (Checked.fresh k) t x
        (right (choose x h)) : ℚ) else ((Checked.pair k).left.score false t x (left (choose x h)) : ℚ))) :
    (Checked.pair k).Aligned := by
  classical
  let f := fun x h => (left (choose x h), right (choose x h))
  let p : Law := Decoder.ofHidden (fun _ : H => (Fintype.card H : ℚ)⁻¹)
    (fun _ => by positivity) ObservedHats.uniform_total f
  apply aligned_of_shared_law C k p
  · intro x r hm
    have ex : ∃ h, f x h = r := by
      by_contra! he
      exact hm (by simp [p, Decoder.ofHidden, he])
    obtain ⟨h,rfl⟩ := ex
    exact hshared (choose x h)
  · intro s t
    unfold exteriorMean
    dsimp only [p]
    rw [expectation_ofHidden]
    exact hcuts s t

end Levine.FiveHats.Third.Mixed
