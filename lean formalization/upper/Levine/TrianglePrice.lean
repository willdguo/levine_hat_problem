import Levine.Terminal.Model
import Levine.TriangleLocal

/-! A price for a mixed error uses the same chosen label in all fifteen
rows. The larger secondary charge applies to the specified difference
from the preferred label. -/

namespace Levine.Triangle.Price

open Finset FiniteGame Terminal Quotient Certificate
open scoped BigOperators

inductive Bonus where
  | primary
  | secondary (shift : Fin 16) (quarter : ℕ)
  deriving DecidableEq

def Bonus.charge (b : Bonus) (h : Word 3) (r : Fin 16) : ℤ :=
  if mono h ∨ r = Local.target h then 0 else
    match b with
    | .primary => 16
    | .secondary a u => if r.val ^^^ (Local.target h).val = a.val then 4 * (u : ℤ) else u

def hats {n : ℕ} (heads : Fin 3 → Fin n) (x : Word n) : Word 3 := fun j => x (heads j)

def wordTotal : (n : ℕ) → (Word n → ℤ) → ℤ
  | 0, f => f Fin.elim0
  | n+1, f => wordTotal n (fun x => f (Fin.cons false x)) +
              wordTotal n (fun x => f (Fin.cons true x))

theorem wordTotal_eq (n : ℕ) (f : Word n → ℤ) : wordTotal n f = ∑ x, f x := by
  induction n with
  | zero =>
    rw [wordTotal, Fintype.sum_unique]
    congr 1
  | succ n ih =>
    let e := Fin.consEquiv (fun _ : Fin (n+1) => Bool)
    have he := e.sum_comp f
    rw [Fintype.sum_prod_type] at he
    rw [← he, wordTotal, ih, ih]
    have hb : (univ : Finset Bool) = {false,true} := by decide
    simp [hb, e]
    rfl

def bonusTable (b : Bonus) (h : Word 3) : Scores :=
  tabulate 4 (fun i => b.charge h ⟨i % 16, Nat.mod_lt _ (by decide)⟩)

theorem lookup_bonus (b : Bonus) (h : Word 3) (r : Fin 16) :
    lookup 4 (bonusTable b h) (labelVector r) = b.charge h r := by
  rw [bonusTable, lookup_tabulate]
  have hr : ∀ r : Fin 16, encode (labelVector r) % 16 = r.val := by decide
  exact congrArg (b.charge h) (Fin.ext (hr r))

def cap {n : ℕ} (m : Model n) (heads : Fin 3 → Fin n) (b : Bonus) (x : Word n) : ℤ :=
  maximum 4 (tableAt n m.coeff (bonusTable b (hats heads x)) x)

theorem charged_le {n : ℕ} (m : Model n) (hw : m.weightsCorrect) (hc : m.coefficientsCorrect)
    (heads : Fin 3 → Fin n) (b : Bonus) (x : Word n) (r : Fin 16) :
    (∑ t, (m.normal t : ℤ) * m.exterior t x r) + b.charge (hats heads x) r ≤ cap m heads b x := by
  have h := lookup_le_maximum 4 (tableAt n m.coeff (bonusTable b (hats heads x)) x) (labelVector r)
  rw [lookup_tableAt, lookup_bonus] at h
  rw [score_eq m hw hc, lookup_tableAt, show lookup 4 zeros (labelVector r) = 0 from lookup_tabulate ..]
  simpa only [zero_add, add_comm (b.charge _ _)] using h

/-- The numerator and denominator encode one of the three class bounds. -/
structure Checked where
  n : ℕ
  model : Model n
  heads : Fin 3 → Fin n
  bonus : Bonus
  num : ℕ
  den : ℕ
  den_pos : 0 < den
  weight_pos : 0 < model.normalWeight
  weights : model.weightsCorrect
  coefficients : model.coefficientsCorrect
  support : (den : ℤ) * wordTotal n (cap model heads bonus) ≤
    (num : ℤ) * 2^n * (model.normalWeight : ℤ)

def uniform (n : ℕ) (_ : Word n) : ℚ := (wordCount n : ℚ)⁻¹

theorem Checked.inequality (c : Checked) (p : Decoder (Word c.n) (Fin 16) ℚ) (B : ℚ)
    (hB : ∀ t, B ≤ expectation (uniform c.n) p (fun x r => (c.model.exterior t x r : ℚ))) :
    (c.model.normalWeight : ℚ) * B +
      expectation (uniform c.n) p (fun x r => (c.bonus.charge (hats c.heads x) r : ℚ)) ≤
        (c.model.normalWeight : ℚ) * ((c.num : ℚ) / c.den) := by
  let row := fun t x r => (c.model.exterior t x r : ℚ)
  let C := fun x => (cap c.model c.heads c.bonus x : ℚ)
  let fee := fun x r => (c.bonus.charge (hats c.heads x) r : ℚ)
  have hs (x) (r) : (∑ t, (c.model.normal t : ℚ) * row t x r) ≤ C x + -fee x r := by
    have h := charged_le c.model c.weights c.coefficients c.heads c.bonus x r
    change _ ≤ (cap _ _ _ x : ℚ) + -(c.bonus.charge _ r : ℚ)
    dsimp only [row]
    exact_mod_cast (by omega : (∑ t, (c.model.normal t : ℤ) * c.model.exterior t x r) ≤
      cap c.model c.heads c.bonus x + -c.bonus.charge (hats c.heads x) r)
  have h := weighted_exterior_le (uniform c.n) (fun x => by unfold uniform; positivity) p
    (fun t => (c.model.normal t : ℚ)) (fun _ => by positivity) row B hB C (fun x r => -fee x r) hs
  have he : expectation (uniform c.n) p (fun x r => -fee x r) =
      -expectation (uniform c.n) p fee := by simp [expectation, mul_neg, sum_neg_distrib]
  have hm : (∑ t, (c.model.normal t : ℚ)) = (c.model.normalWeight : ℚ) := by
    simp only [Model.normalWeight, Nat.cast_sum]
  have hn : (0 : ℚ) < wordCount c.n := Nat.cast_pos.mpr Fintype.card_pos
  have hd : (0 : ℚ) < c.den := by exact_mod_cast c.den_pos
  have hsum : (∑ x, C x) = (wordTotal c.n (cap c.model c.heads c.bonus) : ℤ) := by
    rw [wordTotal_eq, Int.cast_sum]
  have hcard : wordCount c.n = 2^c.n := by simp [wordCount, Word]
  have hsup : (c.den : ℚ) * (wordTotal c.n (cap c.model c.heads c.bonus) : ℚ) ≤
      (c.num : ℚ) * (wordCount c.n : ℚ) * c.model.normalWeight := by
    rw [hcard, Nat.cast_pow]
    exact_mod_cast c.support
  have hcap : (wordTotal c.n (cap c.model c.heads c.bonus) : ℚ) / wordCount c.n ≤
      c.model.normalWeight * ((c.num : ℚ) / c.den) := by
    rw [mul_div_assoc', div_le_div_iff₀ hn hd]
    linarith
  simp only [uniform, ← Finset.mul_sum, hsum, hm, he] at h
  rw [← div_eq_inv_mul] at h
  change _ + expectation (uniform c.n) p fee ≤ _
  linarith

end Levine.Triangle.Price
