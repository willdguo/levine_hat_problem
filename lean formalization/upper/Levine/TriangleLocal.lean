import Levine.TriangleReference
import Levine.CutSpace
import Levine.SevenHat

/-! All repeated-triangle representatives use the same twelve oriented
slots in the usual numbering. Three further edges occupy slots 3, 5, 6.
Their endpoints may be any of the physical hats. -/

namespace Levine.Triangle.Local

open Finset FiniteGame CutSpace
open scoped BigOperators

abbrev Label := Fin 16

def phase (r : Label) (v : ℕ) : ℤ := if SevenHat.oddDot r.val v then -1 else 1

def smallSlot : Fin 3 → ℕ := ![3,5,6]

def diff {n : ℕ} (x : Word n) (i j : Fin n) : ℤ := indicator (x i) - indicator (x j)

def repeated (x : Word 3) (r : Label) : ℤ := 6 * (
  diff x 0 1 * (phase r 1 + phase r 2 + phase r 4 + phase r 7) +
  diff x 1 2 * (phase r 8 + phase r 11 + phase r 13 + phase r 14) +
  diff x 0 2 * (phase r 9 + phase r 10 + phase r 12 + phase r 15))

def target (x : Word 3) : Label :=
  if x 0 && !(x 2) then 0 else if x 1 && !(x 0) then 7 else 8

def penalty (x : Word 3) (r : Label) : ℤ := if ¬mono x ∧ r ≠ target x then 16 else 0

private theorem mixed_table : ∀ (x : Word 3) (r : Label), ¬mono x →
    repeated x r + penalty x r + 8 * ∑ k, |phase r (smallSlot k) - 1| ≤ 48 := by decide

private theorem mono_table : ∀ (x : Word 3) (r : Label), mono x →
    repeated x r + penalty x r = 0 := by decide

def score {n : ℕ} (e : Fin 3 ↪ Fin n) (i j : Fin 3 → Fin n) (x : Word n) (r : Label) : ℤ :=
  repeated (headWord e x) r + 8 * ∑ k, diff x (i k) (j k) * phase r (smallSlot k)

def cap {n : ℕ} (e : Fin 3 ↪ Fin n) (i j : Fin 3 → Fin n) (x : Word n) : ℤ :=
  (if mono (headWord e x) then 0 else 48) + 8 * ∑ k, if mono (headWord e x)
    then indicator (x (i k) != x (j k)) else diff x (i k) (j k)

theorem charged_score_le {n : ℕ} (e : Fin 3 ↪ Fin n) (i j : Fin 3 → Fin n)
    (x : Word n) (r : Label) :
    score e i j x r + penalty (headWord e x) r ≤ cap e i j x := by
  have h1 : ∀ a b c : Bool, (indicator a - indicator b) * (if c then -1 else 1) ≤
      indicator (a != b) := by decide
  have h2 : ∀ a b c : Bool, (indicator a - indicator b) * (if c then -1 else 1) ≤
      (indicator a - indicator b) + |(if c then (-1 : ℤ) else 1)-1| := by decide
  by_cases hm : mono (headWord e x)
  · have h := sum_le_sum (s := (univ : Finset (Fin 3)))
      (fun k _ => h1 (x (i k)) (x (j k)) (SevenHat.oddDot r.val (smallSlot k)))
    change (∑ k, diff x (i k) (j k) * phase r (smallSlot k)) ≤ _ at h
    have ht := mono_table _ r hm
    simp only [score, cap, hm, if_true]
    linarith
  · have h := sum_le_sum (s := (univ : Finset (Fin 3)))
      (fun k _ => h2 (x (i k)) (x (j k)) (SevenHat.oddDot r.val (smallSlot k)))
    change (∑ k, diff x (i k) (j k) * phase r (smallSlot k)) ≤
      ∑ k, (diff x (i k) (j k) + |phase r (smallSlot k)-1|) at h
    rw [sum_add_distrib] at h
    have ht := mixed_table _ r hm
    simp only [score, cap, hm, if_false]
    linarith

private theorem small_edge_budget {n : ℕ} (e : Fin 3 ↪ Fin n) (i j : Fin n) :
    8 * (∑ x : Word n, if mono (headWord e x) then indicator (x i != x j) else diff x i j) ≤
      (wordCount n : ℤ) := by
  let a (x : Word n) := if mono (headWord e x) then indicator (x i != x j) else 0
  let b (x : Word n) := if mono (headWord e x) then 0 else diff x i j
  have hm : ∀ t : Word 3, mono (flip t) ↔ mono t := by decide
  have hb (x : Word n) : b (flip x) = - b x := by
    have he : headWord e (flip x) = flip (headWord e x) := rfl
    by_cases hx : mono (headWord e x)
    · simp [b, he, hm, hx]
    · simp only [b, he, hm, hx, if_false, diff, FiniteGame.flip]
      cases x i <;> cases x j <;> decide
  have h0 := sum_flip b
  simp_rw [hb, sum_neg_distrib] at h0
  have ha := sum_collapse e (fun x => indicator (x i != x j))
  simp only [collapse_apply] at ha
  change _ = 4 * ∑ x, a x at ha
  have hc := crossings_le_half (retractIndex e i) (retractIndex e j)
  have hsum : (∑ x : Word n, if mono (headWord e x) then indicator (x i != x j) else diff x i j) =
      (∑ x, a x) + ∑ x, b x := by
    rw [← sum_add_distrib]
    apply sum_congr rfl
    intro x _
    by_cases h : mono (headWord e x) <;> simp [a,b,h]
  rw [hsum]
  change _ ≤ (Fintype.card (Word n) : ℤ)
  linarith

/-- This estimate allows all possible coincidences between the six extra
endpoints and the three repeated hats. -/
theorem sum_cap {n : ℕ} (e : Fin 3 ↪ Fin n) (i j : Fin 3 → Fin n) :
    ∑ x, cap e i j x ≤ 39 * (wordCount n : ℤ) := by
  let K (t : Word 3) : ℤ := if mono t then 0 else 48
  have hk : (∑ t, K t) = 288 := by decide
  have h := head_sum e K
  rw [hk] at h
  have hb := sum_le_sum (s := (univ : Finset (Fin 3)))
    fun k _ => small_edge_budget e (i k) (j k)
  rw [← Finset.mul_sum, sum_comm] at hb
  simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_ofNat] at hb
  simp only [cap, sum_add_distrib, ← Finset.mul_sum]
  change (∑ x, K (headWord e x)) + _ ≤ _
  change _ ≤ 39 * (Fintype.card (Word n) : ℤ)
  linarith

/-- The normalized score is divided by twelve. At a high observation,
fewer than 3/80 of all inputs have the wrong label on mixed triangles. -/
theorem wrong_mixed_below {n : ℕ} (e : Fin 3 ↪ Fin n) (i j : Fin 3 → Fin n)
    (select : Word n → Label)
    (high : 192 * (wordCount n : ℤ) < 5 * ∑ x, score e i j x (select x)) :
    80 * ((univ.filter (fun x => ¬mono (headWord e x) ∧ select x ≠ target (headWord e x))).card : ℤ) <
      3 * (wordCount n : ℤ) := by
  have h := sum_le_sum (s := (univ : Finset (Word n)))
    (fun x _ => charged_score_le e i j x (select x))
  rw [sum_add_distrib] at h
  have hp : (∑ x, penalty (headWord e x) (select x)) =
      ((univ.filter (fun x => ¬mono (headWord e x) ∧ select x ≠ target (headWord e x))).card : ℤ) * 16 := by
    simp [penalty, ← Finset.sum_filter]
  linarith [sum_cap e i j]

def exteriorNormal : Fin 12 → ℕ := ![1,2,3,4,5,6,9,10,11,12,13,14]

private def contribution (a v : ℕ) (r : Label) : ℤ :=
  if SevenHat.oddDot a v then phase r v else 0

private def largeArc (a : ℕ) (r : Label) (p q s t : ℕ) : ℤ :=
  contribution a p r + contribution a q r + contribution a s r + contribution a t r

/-- The twelve chosen exteriors put weight six on each repeated position
and weight eight on each of the other three positions. -/
def exteriorRow {n : ℕ} (e : Fin 3 ↪ Fin n) (i j : Fin 3 → Fin n)
    (x : Word n) (r : Label) (b : Fin 12) : ℤ :=
  let t := headWord e x
  let a := exteriorNormal b
  diff t 0 1 * largeArc a r 1 2 4 7 +
  diff t 1 2 * largeArc a r 8 11 13 14 +
  diff t 0 2 * largeArc a r 9 10 12 15 +
  ∑ k, diff x (i k) (j k) * contribution a (smallSlot k) r

private theorem arc_counts : ∀ r : Label,
    (∑ b, largeArc (exteriorNormal b) r 1 2 4 7) =
      6 * (phase r 1 + phase r 2 + phase r 4 + phase r 7) ∧
    (∑ b, largeArc (exteriorNormal b) r 8 11 13 14) =
      6 * (phase r 8 + phase r 11 + phase r 13 + phase r 14) ∧
    (∑ b, largeArc (exteriorNormal b) r 9 10 12 15) =
      6 * (phase r 9 + phase r 10 + phase r 12 + phase r 15) ∧
    ∀ k : Fin 3, (∑ b, contribution (exteriorNormal b) (smallSlot k) r) =
      8 * phase r (smallSlot k) := by decide

theorem score_eq_exteriors {n : ℕ} (e : Fin 3 ↪ Fin n) (i j : Fin 3 → Fin n)
    (x : Word n) (r : Label) : (∑ b, exteriorRow e i j x r b) = score e i j x r := by
  obtain ⟨h₁,h₂,h₃,h₄⟩ := arc_counts r
  have hsmall : (∑ b, ∑ k, diff x (i k) (j k) * contribution (exteriorNormal b) (smallSlot k) r) =
      8 * ∑ k, diff x (i k) (j k) * phase r (smallSlot k) := by
    rw [sum_comm, Finset.mul_sum]
    apply sum_congr rfl
    intro k _
    rw [← Finset.mul_sum, h₄]
    ring
  simp only [exteriorRow, sum_add_distrib, hsmall, ← Finset.mul_sum, h₁, h₂, h₃, score, repeated]
  ring

theorem wrong_mixed_of_high_exteriors {n : ℕ} (e : Fin 3 ↪ Fin n) (i j : Fin 3 → Fin n)
    (select : Word n → Label)
    (high : ∀ b, 16 * (wordCount n : ℤ) < 5 * ∑ x, exteriorRow e i j x (select x) b) :
    80 * ((univ.filter (fun x => ¬mono (headWord e x) ∧ select x ≠ target (headWord e x))).card : ℤ) <
      3 * (wordCount n : ℤ) := by
  apply wrong_mixed_below e i j select
  have h := Finset.sum_lt_sum_of_nonempty (s := (univ : Finset (Fin 12))) univ_nonempty
    (fun b _ => high b)
  rw [← Finset.mul_sum _ _ (5 : ℤ), sum_comm] at h
  simp_rw [score_eq_exteriors] at h
  simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_ofNat] at h
  linarith

end Levine.Triangle.Local
