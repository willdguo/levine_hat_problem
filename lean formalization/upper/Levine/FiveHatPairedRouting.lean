import Levine.FiveHatPairedPhysical

/-! Assign each physical output hat in the shared class to its heavier
cell. A transfer from the heavy input mass pays for the light input
mass of that same output hat. -/

namespace Levine.FiveHats.Paired

open FiniteGame Finset HiddenSigns
open Distinct (Label Mode Rule average)
open scoped BigOperators

def high (s : Bool) (a : Fin 5) (first : Bool) : Head :=
  if first then (sharedPair s a).1 else (sharedPair s a).2

def low (s : Bool) (a : Fin 5) (first : Bool) : Head :=
  if first then (sharedPair s a).2 else (sharedPair s a).1

def mate (a : Fin 5) (r : Label) : Label :=
  ⟨r.val ^^^ (mergedNormal a).val, Nat.xor_lt_two_pow
    (show r.val < 2^4 from r.isLt) (show (mergedNormal a).val < 2^4 from (mergedNormal a).isLt)⟩

private def indexOf (s : Bool) (r : Label) : Option Head :=
  match r.val with
  | 0 => some 0
  | 12 => some 1
  | 5 => if s then none else some 2
  | 6 => if s then some 2 else none
  | 15 => if s then none else some 3
  | 8 => if s then some 3 else none
  | 1 => some 4
  | _ => none

def mode (s : Bool) (a : Fin 5) (first : Bool) (r : Label) (os : Bool) : Mode :=
  let h := high s a first
  let l := low s a first
  if r = rawLabel s h then FirstCycle.headMode h true
  else if r = rawLabel s l then FirstCycle.headMode h false
  else match indexOf s r with
    | some j => FirstCycle.headMode j true
    | none => match indexOf s (mate a r) with
      | some j => FirstCycle.headMode j false
      | none => (5,os)

/-- The two full frequencies in the shared class go to opposite signs
of the heavy bin. All other used classes retain their unique bin. -/
theorem mode_correct : ∀ (s : Bool) (a : Fin 5) (first : Bool) (r : Label) (os : Bool),
    let z := mode s a first r os
    if r = rawLabel s (high s a first) then z = FirstCycle.headMode (high s a first) true
    else if r = rawLabel s (low s a first) then z = FirstCycle.headMode (high s a first) false
    else if h : z.1.val < 5 then
      (if z.2 then r = rawLabel s ⟨z.1.val,h⟩ else r = mate a (rawLabel s ⟨z.1.val,h⟩))
    else ∀ i, r ≠ rawLabel s i ∧ r ≠ mate a (rawLabel s i) := by decide +kernel

/-- The transfer covers every possible negative move of one light word
to the heavy bin. Its value is constant on a fixed physical output. -/
def allowance (s : Bool) (a : Fin 5) (first : Bool) (r : Label) : ℤ :=
  if r = rawLabel s (low s a first) then
    if !s && ((high s a first).val+1)%5 = (low s a first).val then 34 else 17
  else 0

theorem allowance_nonneg : ∀ s a first r, 0 ≤ allowance s a first r := by decide +kernel

def transfer (s : Bool) (a : Fin 5) (first : Bool) (r : Label) (x : FlipPattern) : ℤ :=
  (if referenceCell s x = (low s a first).val then allowance s a first r else 0) -
    (if referenceCell s x = (high s a first).val then allowance s a first r else 0)

namespace Inputs

variable {m : ℕ} {L : Type*} [DecidableEq L] (p : Inputs m L)

def favor (l : L) : Bool := decide (p.firstIsHeavy l)

@[simp] theorem high_favor (l : L) : high p.second p.anchor (p.favor l) = p.heavy l := by
  by_cases h : p.firstIsHeavy l <;> simp [high, favor, heavy, h]

@[simp] theorem low_favor (l : L) : low p.second p.anchor (p.favor l) = p.light l := by
  by_cases h : p.firstIsHeavy l <;> simp [low, favor, light, h]

def physicalRule (full : L → Label) (os : FlipPattern → Word m → Bool) : Rule m :=
  fun x h => let l := p.choose x h
    (full l, mode p.second p.anchor (p.favor l) (full l) (os x h))

private theorem average_atoms (F : FlipPattern → Word m → ℚ) :
    average F = ∑ q : Atom m, ((1/32) * weight m) * F q.1 q.2 := by
  rw [Fintype.sum_prod_type]
  simp only [Distinct.average, Distinct.uniform, Finset.mul_sum, mul_assoc]

theorem site_average [Fintype L] (c : L → ℚ) (cell : L → Head) :
    (∑ l, c l * ∑ q, p.mass l (cell l) q) =
      average (fun x h => if referenceCell p.second x = (cell (p.choose x h)).val
        then c (p.choose x h) else 0) := by
  rw [average_atoms]
  simp_rw [Finset.mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro q _
  rw [sum_eq_single (p.choose q.1 q.2)]
  · by_cases h : referenceCell p.second q.1 = (cell (p.choose q.1 q.2)).val <;>
      simp [mass, inCell, h, mul_comm]
  · intro l _ hn
    simp [mass, inCell, Ne.symm hn]
  · simp

theorem average_transfer [Fintype L] (full : L → Label) :
    average (fun x h => (transfer p.second p.anchor (p.favor (p.choose x h))
      (full (p.choose x h)) x : ℚ)) ≤ 0 := by
  let c := fun l => (allowance p.second p.anchor (p.favor l) (full l) : ℚ)
  have hn (l : L) : 0 ≤ c l := by
    dsimp only [c]
    exact_mod_cast allowance_nonneg p.second p.anchor (p.favor l) (full l)
  have hh := sum_le_sum (s := (univ : Finset L)) (fun l _ =>
    mul_le_mul_of_nonneg_left (p.larger_mass l) (hn l))
  rw [p.site_average c p.light, p.site_average c p.heavy] at hh
  have expanded (x : FlipPattern) (h : Word m) :
      (transfer p.second p.anchor (p.favor (p.choose x h)) (full (p.choose x h)) x : ℚ) =
        (if referenceCell p.second x = (p.light (p.choose x h)).val then c (p.choose x h) else 0) -
        (if referenceCell p.second x = (p.heavy (p.choose x h)).val then c (p.choose x h) else 0) := by
    simp only [transfer, Int.cast_sub, low_favor, high_favor, c]
    push_cast
    rfl
  simp_rw [expanded]
  rw [Distinct.average_sub]
  exact sub_nonpos.mpr hh

end Inputs

theorem actualMean_congr {m : ℕ} {f g : Rule m} (h : ∀ x w, (f x w).2 = (g x w).2) :
    Distinct.actualMeanHalfRange f = Distinct.actualMeanHalfRange g := by
  have hs (z : FlipPattern) : Distinct.actualScore f z = Distinct.actualScore g z := by
    funext i
    unfold Distinct.actualScore
    simp_rw [h]
  simp only [Distinct.actualMeanHalfRange, hs]

end Levine.FiveHats.Paired
