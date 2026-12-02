import Levine.Terminal.Support
import Levine.SevenHat
import Levine.CutSpace
import Levine.GraphRecord

/-! A proof checker for weighted exterior prices at a terminal graph.
Its integer support is computed by branching over actual input hats.
The data may supply intermediate coefficients, which are checked against
the oriented edges and the fifteen normal weights. -/

namespace Levine.Terminal

open Finset Quotient FiniteGame CutSpace Certificate
open scoped BigOperators

set_option maxHeartbeats 1000000

abbrev Slot := Fin 15
abbrev Label := Fin 16

def labelVector (r : Label) : Cube 4 := fun j => if r.val.testBit j.val then 1 else 0
def phase (r : Label) (v : Slot) : ℤ := if SevenHat.oddDot r.val (v.val+1) then -1 else 1

def zeros : Scores := tabulate 4 (fun _ => 0)

/-- Column 0 through column 15 in ordinary numeric label order. The
table branches first on the least significant bit of the label. -/
def scores (a b c d e f g h i j k l m n o p : ℤ) : Scores :=
  ((((a,i),(e,m)),((c,k),(g,o))),(((b,j),(f,n)),((d,l),(h,p))))

structure Model (n : ℕ) where
  edge : Slot → Fin n × Fin n
  normal : Slot → ℕ
  weight : Slot → ℤ
  coeff : Fin n → Scores

def Model.witness {n : ℕ} (m : Model n) (k : Fin n) (v : Slot) : ℤ :=
  (if k = (m.edge v).1 then 1 else 0) - (if k = (m.edge v).2 then 1 else 0)

def Model.cost {n : ℕ} (m : Model n) (x : Word n) (r : Label) (v : Slot) : ℤ :=
  (indicator (x (m.edge v).1) - indicator (x (m.edge v).2)) * phase r v

def Model.exterior {n : ℕ} (m : Model n) (t : Slot) (x : Word n) (r : Label) : ℤ :=
  ∑ v, if SevenHat.inside t v then m.cost x r v else 0

def Model.normalWeight {n : ℕ} (m : Model n) : ℕ := ∑ t, m.normal t

def Model.weightsCorrect {n : ℕ} (m : Model n) : Prop :=
  ∀ v, (∑ t, if SevenHat.inside t v then (m.normal t : ℤ) else 0) = m.weight v

def Model.coefficientsCorrect {n : ℕ} (m : Model n) : Prop :=
  ∀ k r, lookup 4 (m.coeff k) (labelVector r) =
    ∑ v, m.witness k v * (m.weight v * phase r v)

def Model.withinCutoff {n : ℕ} (m : Model n) : Prop :=
  5 * supportSum (List.ofFn m.coeff) zeros ≤ 16 * (2 : ℤ)^n * (m.normalWeight : ℤ)

theorem score_eq {n : ℕ} (m : Model n) (h₁ : m.weightsCorrect)
    (h₂ : m.coefficientsCorrect) (x : Word n) (r : Label) :
    (∑ t, (m.normal t : ℤ) * m.exterior t x r) =
      lookup 4 (tableAt n m.coeff zeros x) (labelVector r) := by
  unfold Model.exterior
  rw [sum_exterior_weights, lookup_tableAt, show lookup 4 zeros (labelVector r) = 0 from lookup_tabulate ..]
  simp only [fun k => h₂ k r, zero_add]
  calc
    _ = ∑ v, ∑ k : Fin n, (indicator (x k) * m.witness k v) * (m.weight v * phase r v) := by
      apply sum_congr rfl
      intro v _
      change (∑ t, if SevenHat.inside t v then (m.normal t : ℤ) else 0) * m.cost x r v = _
      rw [h₁ v]
      rw [← Finset.sum_mul]
      simp [Model.witness, mul_sub, mul_ite, sum_sub_distrib, Model.cost]
      ring
    _ = _ := by
      rw [sum_comm]
      apply sum_congr rfl
      intro k _
      cases x k <;> simp [indicator]

/-- Every common decoder, including those obtained by conditioning on
unused hats, is bounded by the checked price. -/
theorem excludes {n : ℕ} (m : Model n) (h₀ : 0 < m.normalWeight)
    (h₁ : m.weightsCorrect) (h₂ : m.coefficientsCorrect) (h₃ : m.withinCutoff)
    (p : Decoder (Word n) Label ℚ) (B : ℚ)
    (hB : ∀ t, B ≤ expectation (fun _ => (wordCount n : ℚ)⁻¹) p
      (fun x r => (m.exterior t x r : ℚ))) : B ≤ 16/5 := by
  let cap (x : Word n) := maximum 4 (tableAt n m.coeff zeros x)
  have hs (x : Word n) (r : Label) :
      (∑ t, (m.normal t : ℤ) * m.exterior t x r) ≤ cap x :=
    (score_eq m h₁ h₂ x r).le.trans (lookup_le_maximum _ _ _)
  have h := weighted_exterior_le (fun _ : Word n => (wordCount n : ℚ)⁻¹) (by intro x; positivity) p
    (fun t => (m.normal t : ℚ)) (by intro t; dsimp only; positivity)
    (fun t x r => (m.exterior t x r : ℚ)) B hB (fun x => (cap x : ℚ)) (fun _ _ => 0)
    (by intro x r; dsimp only; rw [add_zero]; exact_mod_cast hs x r)
  have hsum : (∑ x, (cap x : ℚ)) = (supportSum (List.ofFn m.coeff) zeros : ℤ) := by
    rw [supportSum_ofFn, Int.cast_sum]
  have hmass : (∑ t, (m.normal t : ℚ)) = (m.normalWeight : ℚ) := by
    simp only [Model.normalWeight, Nat.cast_sum]
  have he : expectation (fun _ : Word n => (wordCount n : ℚ)⁻¹) p (fun _ _ => 0) = 0 := by
    simp [expectation]
  rw [hmass,he,add_zero,← Finset.mul_sum,hsum] at h
  have N : (0 : ℚ) < wordCount n := Nat.cast_pos.mpr Fintype.card_pos
  have M : (0 : ℚ) < m.normalWeight := by exact_mod_cast h₀
  have hc : wordCount n = 2^n := by simp [wordCount, Word]
  have hq : 5 * (supportSum (List.ofFn m.coeff) zeros : ℚ) ≤ 16 * (wordCount n : ℚ) * m.normalWeight := by
    rw [hc, Nat.cast_pow]
    unfold Model.withinCutoff at h₃
    exact_mod_cast h₃
  rw [← div_eq_inv_mul] at h
  have hx := (le_div_iff₀ N).mp h
  apply (le_of_mul_le_mul_left (a := (m.normalWeight : ℚ)) _ M)
  apply (le_of_mul_le_mul_right (a := (wordCount n : ℚ)) _ N)
  linarith only [hx,hq]

structure Verified where
  hats : ℕ
  orientation : ℕ
  stars : List ℕ
  model : Model hats
  size_eq : stars.length = hats
  edges_eq : ∀ v : Slot, GraphRecord.ends orientation stars (v.val+1) =
    [(model.edge v).1.val, (model.edge v).2.val]
  positive : 0 < model.normalWeight
  weights : model.weightsCorrect
  coefficients : model.coefficientsCorrect
  cutoff : model.withinCutoff

theorem Verified.excludes (v : Verified) (p : Decoder (Word v.hats) Label ℚ) (B : ℚ)
    (hB : ∀ t, B ≤ expectation (fun _ => (wordCount v.hats : ℚ)⁻¹) p
      (fun x r => (v.model.exterior t x r : ℚ))) : B ≤ 16/5 :=
  Terminal.excludes v.model v.positive v.weights v.coefficients v.cutoff p B hB

end Levine.Terminal
