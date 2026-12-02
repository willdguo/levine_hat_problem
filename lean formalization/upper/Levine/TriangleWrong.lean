import Levine.TriangleScore

/-! On a wrong old class the restored sign is either fixed or is a
fixed multiple of a different representative sign. Exactly half the
eight target words disagree with the intended representative. -/

namespace Levine.Triangle

open FiniteGame Finset
open scoped BigOperators Classical

private def readTarget (tag : Option (Fin 3)) (base : Bool) (z : Word 3) :=
  match tag with
  | none => base
  | some j => if base then !z j else z j

private theorem four_disagree : ∀ (tag : Option (Fin 3)) (i : Fin 3) (b : Bool), tag≠some i →
    (∑ z : Word 3, if readTarget tag b z ≠ z i then (1:ℕ) else 0)=4 := by decide +kernel

theorem wrong_changes_le {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (g : Strategy n)
    (group : Fin n → Option (Fin 3)) (y : Word n) :
    signChanges g (correctedChoice ex ey g group) y ≤ (wrongSet ex g group).card := by
  apply Finset.card_le_card
  intro x h
  by_contra bad
  exact (Finset.mem_filter.mp h).2 (by simp [correctedChoice,bad])

theorem wrong_changes_mean {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (g : Strategy n)
    (group : Fin n → Option (Fin 3)) (base : Word n)
    (groups : ∀ i, group (ey i)=some i) (rep : ∀ i, base (ey i)=false) :
    (𝔼 z : Word 3, (signChanges g (correctedChoice ex ey g group) (targetWord group base z):ℝ)) =
      ((wrongSet ex g group).card:ℝ)/2 := by
  let H := correctedChoice ex ey g group
  let W := wrongSet ex g group
  have htarget (z : Word 3) (i : Fin 3) : targetWord group base z (ey i) = z i := by
    simp [targetWord,groups,rep]
  have piece (x : Word n) : (∑ z : Word 3, if targetWord group base z (g x)≠targetWord group base z (H x)
        then (1:ℕ) else 0) = 4*(if x∈W then 1 else 0) := by
    by_cases wrong : x∈W
    · have hw := (Finset.mem_filter.mp wrong).2.2
      have h := four_disagree (group (g x)) (forward (headWord ex x)) (base (g x)) hw
      have choice : H x=ey (forward (headWord ex x)) := if_pos wrong
      simp only [choice, htarget, if_pos wrong, mul_one]
      exact h
    · have choice : H x=g x := if_neg wrong
      simp [wrong,choice]
  have global : (∑ z : Word 3, signChanges g H (targetWord group base z)) = 4*W.card := by
    simp only [signChanges, Finset.card_filter]
    rw [Finset.sum_comm]
    simp_rw [piece, ← Finset.mul_sum, Finset.sum_boole, Finset.filter_mem_eq_inter, Finset.univ_inter]
    simp
  have cast : (∑ z : Word 3, (signChanges g H (targetWord group base z):ℝ)) = 4*(W.card:ℝ) := by
    exact_mod_cast global
  rw [Fintype.expect_eq_sum_div_card, show Fintype.card (Word 3)=8 by simp [Word]]
  change (∑ z : Word 3, (signChanges g H (targetWord group base z):ℝ))/8 = (W.card:ℝ)/2
  rw [cast]
  ring

end Levine.Triangle
