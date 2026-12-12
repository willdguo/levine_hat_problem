import Levine.SevenProductPackedSupport
import Levine.GradientMixture
import Levine.GradientPackedTable
import Levine.ChartPackedColumns

/-! Check all orientations of a signed cut at once. Each entry occupies
one signed 32-bit field. The proposed maximum is checked against each
of the sixteen character costs, in both directions needed for the spread. -/
namespace Levine.GradientLanes

open Anchor CutSpace GradientMask GradientMixture QuotientBridge SevenProduct.Packed
open Finset
open scoped BigOperators

set_option maxHeartbeats 1000000

theorem vector_sum {n k : ℕ} (f : Fin n → Fin k → ℤ) :
    vector (fun i => ∑ j, f i j) = ∑ j, vector (fun i => f i j) := by
  suffices ∀ s : Finset (Fin k), vector (fun i => ∑ j ∈ s, f i j) =
      ∑ j ∈ s, vector (fun i => f i j) from this univ
  intro s
  induction s using Finset.induction_on with
  | empty => simp [vector_zero]
  | insert j s hj ih => simp only [sum_insert hj, vector_add, ih]

def field (z : ℕ) {n : ℕ} (i : Fin n) : ℤ := digit z i.val

def bounded (n z : ℕ) : Bool :=
  decide (z < wordBase^n) && ((z &&& guard n) == 0) &&
    accepted (2048 * (ones n : ℤ) - z) n

theorem fields {n z : ℕ} (ok : bounded n z = true) :
    vector (fun i : Fin n => field z i) = z ∧ ∀ i : Fin n, 0 ≤ field z i ∧ field z i ≤ 2048 := by
  simp only [bounded, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at ok
  obtain ⟨⟨fit,hg⟩,hi⟩ := ok
  have eq : vector (fun i : Fin n => field z i) = z := decode_vector n z fit
  refine ⟨eq,fun i => ⟨Int.natCast_nonneg _,?_⟩⟩
  apply vector_dominates (fun _ => 2048) (fun j : Fin n => field z j) _ _ i
  · intro j
    have h := digit_small n z hg j
    unfold marker at h ⊢
    dsimp only [field]
    omega
  · rwa [constant,eq]

def tight (n upper : ℕ) (xs : Fin 16 → ℤ) : Bool :=
  let t := guess n xs
  bounded n t && (List.finRange 16).all fun i =>
    accepted ((t : ℤ) - xs i) n && accepted ((upper : ℤ) + xs i - t) n

theorem tight_at {n upper : ℕ} (xs : Fin 16 → ℤ) (f : Fin n → Fin 16 → ℤ)
    (code : ∀ r, vector (fun i => f i r) = xs r)
    (small : ∀ i r, 0 ≤ f i r ∧ f i r ≤ 2048)
    (hu : bounded n upper = true) (ok : tight n upper xs = true) (i : Fin n) :
    GradientMask.range (f i) ≤ field upper i := by
  let t := guess n xs
  obtain ⟨ht,all⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨top,st⟩ := fields (z:=t) ht
  obtain ⟨up,su⟩ := fields hu
  obtain ⟨a, _, ha⟩ := exists_mem_eq_sup' univ_nonempty (f i)
  obtain ⟨b, _, hb⟩ := exists_mem_eq_inf' univ_nonempty (f i)
  have ma : f i a ≤ field t i := by
    apply vector_dominates (fun j => field t j) (fun j => f j a) _ _ i
    · intro j
      have := small j a
      have := st j
      dsimp only [marker]
      omega
    · rw [top,code]
      exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp all a (List.mem_finRange _))).1
  have mb : field t i ≤ field upper i + f i b := by
    apply vector_dominates (fun j => field upper j + f j b) (fun j => field t j) _ _ i
    · intro j
      have := small j b
      have := st j
      have := su j
      dsimp only [marker]
      omega
    · rw [vector_add, top, up, code]
      exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp all b (List.mem_finRange _))).2
  rw [GradientMask.range,ha,hb]
  omega

structure Batch (n : ℕ) where
  w : Weights
  weights : Fin 15 → ℕ
  labels : Fin n → Fin 1024
  columns : Fin 15 → ℤ
  pos : ∃ j, 0 < w j
  read : ∀ j, edge w j = weights j
  small : ∀ j, weights j ≤ 128
  col : ∀ j, vector (fun i => indicator
    ((GradientMask.pack (CensusOrientation.bitRepresentative (labels i))).testBit j.val)) = columns j

namespace Batch
variable {n : ℕ} (b : Batch n)

def term (c h : ℕ) (j : Fin 15) : ℤ :=
  if c.testBit j.val then (b.weights j : ℤ) *
    (if h.testBit j.val then (ones n : ℤ) - b.columns j else b.columns j) else 0

def row (c neg : ℕ) (r : Fin 16) : ℤ :=
  (List.ofFn (b.term c (neg ^^^ Quotient.simplexMask r.val))).sum

def orientation (i : Fin n) := GradientMask.pack (CensusOrientation.bitRepresentative (b.labels i))

theorem term_code (c h : ℕ) (j : Fin 15) :
    vector (fun i : Fin n => if (c &&& (b.orientation i ^^^ h)).testBit j.val then edge b.w j else 0) =
      b.term c h j := by
  have eq (i : Fin n) :
      (if (c &&& (b.orientation i ^^^ h)).testBit j.val then edge b.w j else 0) =
      (if c.testBit j.val then (b.weights j : ℤ) *
        (if h.testBit j.val then 1 - indicator ((b.orientation i).testBit j.val)
          else indicator ((b.orientation i).testBit j.val)) else 0) := by
    cases hc : c.testBit j.val <;> cases hh : h.testBit j.val <;>
      cases ho : (b.orientation i).testBit j.val <;>
        simp [Nat.testBit_and, Nat.testBit_xor, hc, hh, ho, b.read, indicator]
  simp_rw [eq]
  cases hc : c.testBit j.val <;> cases hh : h.testBit j.val <;>
    simp only [term,hc,hh,if_true,Bool.false_eq_true,if_false,vector_zero,vector_mul,
      vector_sub,constant,orientation,b.col,one_mul]

theorem row_code (c neg : ℕ) (r : Fin 16) :
    vector (fun i => GradientMixture.entry b.w c (b.orientation i ^^^ neg) r) = b.row c neg r := by
  simp only [GradientMixture.entry, cost, Nat.xor_assoc, vector_sum, row, List.sum_ofFn, b.term_code]

theorem small_cost (mask : ℕ) : 0 ≤ cost b.w mask ∧ cost b.w mask ≤ 2048 := by
  have h (j : Fin 15) :
      0 ≤ (if mask.testBit j.val then edge b.w j else 0) ∧
      (if mask.testBit j.val then edge b.w j else 0) ≤ 128 := by
    rw [b.read]
    have := b.small j
    split <;> omega
  unfold cost
  refine ⟨sum_nonneg fun j _ => (h j).1, ?_⟩
  exact (sum_le_sum fun j _ => (h j).2).trans (by simp)

theorem signed_at (c neg upper : ℕ) (hu : bounded n upper = true)
    (ok : tight n upper (b.row c neg) = true) (i : Fin n) :
    spreadBound b.w c (b.orientation i ^^^ neg) ≤ field upper i :=
  tight_at _ (fun j => GradientMixture.entry b.w c (b.orientation j ^^^ neg))
    (b.row_code c neg) (fun _ _ => b.small_cost _) hu ok i

end Batch
end Levine.GradientLanes
