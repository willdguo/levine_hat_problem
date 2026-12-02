import Levine.Quotient.Base
import Levine.QuotientBridge

/-! Agreement between the Hamming distance on a physical cut and the
integer masks used in the quotient calculation. -/

namespace Levine.QuotientBridge

open Finset Anchor CutSpace
open scoped BigOperators

def numberedPoint (j : Fin 15) : Point :=
  ⟨pointOfNat (j.val+1), (by decide : ∀ j : Fin 15, pointOfNat (j.val+1) ≠ 0) j⟩

def numbered : Fin 15 ≃ Point where
  toFun := numberedPoint
  invFun v := ⟨idx v - 1, (by decide : ∀ v : Point, idx v - 1 < 15) v⟩
  left_inv := by decide
  right_inv := by decide

private def readFree (w : ℕ) (p : Point) : Bool :=
  match freeIndex p with
  | none => false
  | some j => w.testBit j.val

private theorem section_lookup (w : ℕ) (j : Fin 15) :
    (Quotient.sectionMask w).testBit j.val = readFree w (numbered j) := by
  have lo (k : ℕ) (hk : k < 15) : (1 : ℕ).testBit k = decide (k = 0) :=
    (by decide : ∀ k : Fin 15, (1 : ℕ).testBit k.val = decide (k.val = 0)) ⟨k,hk⟩
  have mid (k : ℕ) (hk : k < 15) : (14 : ℕ).testBit k = decide (0 < k ∧ k ≤ 3) :=
    (by decide : ∀ k : Fin 15, (14 : ℕ).testBit k.val = decide (0 < k.val ∧ k.val ≤ 3)) ⟨k,hk⟩
  have hi (k : ℕ) (hk : k < 15) : (2032 : ℕ).testBit k = decide (4 ≤ k ∧ k ≤ 10) :=
    (by decide : ∀ k : Fin 15, (2032 : ℕ).testBit k.val = decide (4 ≤ k.val ∧ k.val ≤ 10)) ⟨k,hk⟩
  fin_cases j <;>
    simp (config := {decide := true}) only [Quotient.sectionMask, Nat.testBit_or,
      Nat.testBit_shiftLeft, Nat.testBit_and] <;>
    norm_num <;> (try simp (config := {decide := true}) (disch := decide) only [lo, mid, hi]) <;>
    (try norm_num) <;> first | rfl | exact (Nat.testBit_zero w).symm

theorem encode_testBit {d : ℕ} (q : Quotient.Cube d) (j : Fin d) :
    (Quotient.encode q).testBit j.val = decide (q j ≠ 0) := by
  induction d with
  | zero => exact j.elim0
  | succ d ih =>
    have h := Quotient.encode_cons (q 0) (Fin.tail q)
    rw [Fin.cons_self_tail] at h
    rw [h]
    refine Fin.cases ?_ (fun k ↦ ?_) j
    · rw [Fin.val_zero, Nat.testBit_zero]
      have hb : ∀ b : Bit, b = 0 ∨ b = 1 := by decide
      rcases hb (q 0) with hz | ho
      · simp [hz]
      · simp [ho]
    · rw [Fin.val_succ, Nat.testBit_add_one]
      have hdiv : ((if q 0 = 1 then 1 else 0) + 2 * Quotient.encode (Fin.tail q)) / 2 =
          Quotient.encode (Fin.tail q) := by split <;> omega
      rw [hdiv]
      exact ih (Fin.tail q) k

theorem section_bit (q : Coordinates) (j : Fin 15) :
    (Quotient.sectionMask (Quotient.encode q)).testBit j.val =
    bits (zeroSection q) (numbered j) := by
  rw [section_lookup]
  unfold readFree bits zeroSection
  cases h : freeIndex (numbered j) with
  | none => rfl
  | some k => exact encode_testBit q k

theorem simplex_bit : ∀ (r : Fin 16) (j : Fin 15),
    (Quotient.simplexMask r.val).testBit j.val = member (pointOfNat r.val) (numbered j) := by decide

private theorem pop_eq_sum (n w : ℕ) :
    (((List.range n).filter (fun i ↦ w.testBit i)).length : ℤ) =
      ∑ i : Fin n, indicator (w.testBit i.val) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ, List.filter_append, List.length_append, Nat.cast_add, Fin.sum_univ_castSucc]
    simp only [Fin.coe_castSucc, Fin.val_last]
    rw [← ih]
    cases h : w.testBit n <;> simp [h, indicator]

theorem distance_eq_mask (q : Coordinates) (r : Fin 16) :
    distance (bits (zeroSection q)) (pointOfNat r.val) =
      Quotient.pop15 (Quotient.sectionMask (Quotient.encode q) ^^^ Quotient.simplexMask r.val) := by
  unfold distance Quotient.pop15
  rw [← Equiv.sum_comp numbered
    (fun v ↦ indicator (bits (zeroSection q) v != member (pointOfNat r.val) v)), pop_eq_sum]
  apply sum_congr rfl
  intro j _
  rw [Nat.testBit_xor, section_bit, simplex_bit]

private theorem le_fold_min (b : ℤ) (f : ℕ → ℕ) (xs : List ℕ) (a : ℕ) :
    b ≤ (xs.foldl (fun acc i ↦ min acc (f i)) a : ℕ) ↔
    b ≤ (a : ℤ) ∧ ∀ i ∈ xs, b ≤ (f i : ℤ) := by
  induction xs generalizing a with
  | nil => simp
  | cons x xs ih =>
    simp only [List.foldl_cons, ih, Nat.cast_min, le_min_iff, List.forall_mem_cons]
    tauto

private theorem le_encoded_leader (b : ℤ) (q : Coordinates) :
    b ≤ Quotient.leader q ↔ b ≤ 15 ∧ ∀ r : Fin 16,
      b ≤ (Quotient.pop15 (Quotient.sectionMask (Quotient.encode q) ^^^ Quotient.simplexMask r.val) : ℤ) := by
  unfold Quotient.leader Quotient.leaderNat
  rw [le_fold_min]
  simp only [Nat.cast_ofNat, List.mem_range]
  constructor
  · rintro ⟨h,k⟩
    exact ⟨h, fun r ↦ k r.val r.isLt⟩
  · rintro ⟨h,k⟩
    exact ⟨h, fun r hr ↦ k ⟨r,hr⟩⟩

private theorem leader_le_fifteen (c : Point → Bool) : leader c ≤ 15 := by
  apply (Finset.inf'_le (distance c) (mem_univ (0 : Four))).trans
  have h : ∀ b, indicator b ≤ 1 := by decide
  have h' := Finset.sum_le_sum (s := (univ : Finset Point)) fun v _ ↦ h (c v != member 0 v)
  simpa [distance, point_count] using h'

theorem section_leader_eq (q : Coordinates) :
    leader (bits (zeroSection q)) = Quotient.leader q := by
  apply le_antisymm
  · refine (le_encoded_leader _ q).mpr ⟨leader_le_fifteen _, ?_⟩
    intro r
    rw [← distance_eq_mask]
    exact Finset.inf'_le _ (mem_univ _)
  · have h := ((le_encoded_leader _ q).mp (le_refl (Quotient.leader q))).2
    apply Finset.le_inf'
    intro t _
    obtain ⟨r, rfl⟩ := (by decide : ∀ t : Four, ∃ r : Fin 16, pointOfNat r.val = t) t
    rw [distance_eq_mask]
    exact h r

theorem encoded_screen_of_range_eq {n : ℕ} (hn : 0 < n) (g : FiniteGame.Strategy n)
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange hn g) T)
    (y : Observations n) (hh : (16 / 5 : ℝ) < exterior (halfRange hn g) T y)
    (i j : Point → Fin n) (f : FiniteGame.Word n → Four →ₗ[Bit] Bit)
    (hr : ∀ v : Point, halfRange hn g ((extend T y) v.1) =
      (↑(∑ x, value i j f x v) : ℝ) / (wordCount n : ℝ)) :
    let F := projected i j
    2 * rangeSum F Quotient.leader < 7 * (Nat.card (LinearMap.range F) : ℤ) := by
  simpa only [section_leader_eq] using quotient_screen_of_distance i j
    (distance_screen i j f (exterior_budget_of_range_eq hn g hT y hh i j f hr))

/-- Exact quotient-image form of the cutoff used in the catalogue. -/
theorem encoded_quotient_screen {n : ℕ} (hn : 0 < n) (g : FiniteGame.Strategy n)
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange hn g) T)
    (y : Observations n) (hh : (16 / 5 : ℝ) < exterior (halfRange hn g) T y) :
    let S := extend T y
    let F := projected (head hn g S) (tail hn g S)
    2 * rangeSum F Quotient.leader < 7 * (Nat.card (LinearMap.range F) : ℤ) := by
  simpa only [section_leader_eq] using physical_quotient_screen hn g hT y hh

end Levine.QuotientBridge
