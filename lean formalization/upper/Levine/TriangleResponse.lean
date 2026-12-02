import Levine.TriangleCosts
import Levine.TrianglePerturbation

/-! Conditioning on the signs outside the three classes and the
sign ratios inside them leaves the three representative signs free. -/

namespace Levine.Triangle

open FiniteGame Finset
open scoped BigOperators Classical

def targetWord {n : ℕ} (group : Fin n → Option (Fin 3)) (base : Word n)
    (z : Word 3) (j : Fin n) : Bool :=
  match group j with
  | none => base j
  | some i => if base j then !z i else z i

noncomputable def referenceChoice {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (g : Strategy n) (x : Word n) :=
  if mono (headWord ex x) then g x else ey (forward (headWord ex x))

noncomputable def correctedChoice {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (g : Strategy n)
    (group : Fin n → Option (Fin 3)) (x : Word n) :=
  if x ∈ wrongSet ex g group then ey (forward (headWord ex x)) else g x

noncomputable def changedClass {n : ℕ} (ex : Fin 3 ↪ Fin n) (g : Strategy n)
    (group : Fin n → Option (Fin 3)) (base x : Word n) : Option (Fin 3) :=
  if x ∈ rightSet ex g group ∧ base (g x) = true then some (forward (headWord ex x)) else none

private theorem corrected_read {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (g : Strategy n)
    (group : Fin n → Option (Fin 3)) (base : Word n)
    (groups : ∀ i, group (ey i)=some i) (rep : ∀ i, base (ey i)=false)
    (z : Word 3) (x : Word n) :
    sign (targetWord group base z (correctedChoice ex ey g group x))-
        sign (targetWord group base z (referenceChoice ex ey g x)) =
      match changedClass ex g group base x with
      | none => 0
      | some i => -2*sign (z i) := by
  have h (i : Fin 3) : targetWord group base z (ey i) = z i := by simp [targetWord, groups, rep]
  by_cases hm : mono (headWord ex x)
  · simp [referenceChoice, correctedChoice, changedClass, rightSet, wrongSet, hm]
  · by_cases hg : group (g x) = some (forward (headWord ex x))
    · cases hh : base (g x) <;>
        simp [referenceChoice, correctedChoice, changedClass, rightSet, wrongSet, hm, hg, hh, groups, rep,
          targetWord]
      ring
    · simp [referenceChoice, correctedChoice, changedClass, rightSet, wrongSet, hm, hg, h]

noncomputable def changedMoment {n : ℕ} (C : Word n → Option (Fin 3)) (i : Fin 3) (k : Fin n) :=
  4*(𝔼 x : Word n, if C x=some i then sign (x k) else 0)

/-- The corrected physical score shift is exactly minus one half of
the three signed mismatch moments. Both selectors and all auxiliary
input and output hats remain in the statement. -/
theorem physical_corrected_score {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (g : Strategy n)
    (group : Fin n → Option (Fin 3)) (base : Word n)
    (groups : ∀ i, group (ey i)=some i) (rep : ∀ i, base (ey i)=false)
    (z : Word 3) (k : Fin n) :
    let y := targetWord group base z
    let C := changedClass ex g group base
    (𝔼 x : Word n, sign (x k)*(sign (y (correctedChoice ex ey g group x))-
        sign (y (referenceChoice ex ey g x)))) =
      -(∑ i, sign (z i)*changedMoment C i k)/2 := by
  let C := changedClass ex g group base
  let y := targetWord group base z
  have P (x : Word n) : sign (x k)*(sign (y (correctedChoice ex ey g group x))-
      sign (y (referenceChoice ex ey g x))) =
      -2*(∑ i : Fin 3, sign (z i)*(if C x=some i then sign (x k) else 0)) := by
    have h := corrected_read ex ey g group base groups rep z x
    change sign (y (correctedChoice ex ey g group x))-sign (y (referenceChoice ex ey g x)) =
      (match C x with | none => 0 | some i => -2*sign (z i)) at h
    rw [h]
    cases eq : C x with
    | none => simp
    | some i => simp [mul_ite]; ring
  change (𝔼 x : Word n, sign (x k)*(sign (y (correctedChoice ex ey g group x))-
        sign (y (referenceChoice ex ey g x)))) = -(∑ i, sign (z i)*changedMoment C i k)/2
  simp_rw [P, ← Finset.mul_expect, Finset.expect_sum_comm, ← Finset.mul_expect, changedMoment]
  have h (a : Fin 3 → ℝ) (b : Fin 3 → ℝ) :
      (-2:ℝ)*(∑ i, a i*b i) = -(∑ i, a i*(4*b i))/2 := by
    rw [Fin.sum_univ_three, Fin.sum_univ_three]; ring
  exact h _ _

end Levine.Triangle
