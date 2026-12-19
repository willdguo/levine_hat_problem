import Levine.LocalDoublePolarLift
import Levine.LocalDoublePolarDual

/-! A group of cuts with inconsistent parity requirements loses a
specified number of points on some member. Add these losses only when
the eligible cuts in the different groups are disjoint. Auxiliary cuts
with zero target may be reused without restriction. -/
namespace Levine.LocalDoubleCut.Polar

open Anchor CutSpace QuotientBridge GradientMask Finset FiniteGame
open SpaceCensus PhysicalCutMasks MarkedCutTable SpaceCensus.CensusTable
open ChartWalshPrice.Adaptive
open private total_members from Levine.PhysicalCutMaskBatch
open scoped BigOperators

structure Group (r : ℕ) where
  size : ℕ
  address : Fin size → Cells r
  target : Fin size → ℕ
  equations : List (Equation size)
  loss : ℕ
  support : ℕ

variable {r k m n : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}

def valid (k m : ℕ) (g : Group r) :=
  conflict (cachedField k ∘ g.address) (dual r k m) g.target g.equations &&
  (List.finRange g.size).all fun z =>
    let x := g.address z
    m.testBit x.val && ((g.target z == 0) ||
      (g.support.testBit x.val && forces (cachedField k x) (g.target z) g.loss))

def distinct : List (Group r) → ℕ → Bool
  | [], _ => true
  | g::gs, used => ((g.support &&& used) == 0) && distinct gs (g.support ||| used)

def excess (r k m : ℕ) :=
  (List.ofFn fun x : Cells r =>
    if m.testBit x.val then (peak (cachedField k x) : ℤ) - 6 else 0).sum

def paid (k m : ℕ) (gs : List (Group r)) :=
  gs.all (valid k m) && distinct gs 0 &&
  decide (excess r k m ≤ ((gs.map Group.loss).sum : ℤ))

private theorem distinct_sum (slack : Members r m → ℤ)
    (nonneg : ∀ x, 0 ≤ slack x) (gs : List (Group r))
    (covered : ∀ g ∈ gs, ∃ x, g.support.testBit x.val.val = true ∧ 2*(g.loss : ℤ) ≤ slack x)
    (used : ℕ) (ok : distinct gs used = true) :
    2*((gs.map Group.loss).sum : ℤ) ≤
      ∑ x : Members r m, if used.testBit x.val.val then 0 else slack x := by
  induction gs generalizing used with
  | nil =>
    simp only [List.map_nil,List.sum_nil,Nat.cast_zero,mul_zero]
    apply Finset.sum_nonneg
    intro x _
    split
    · exact le_rfl
    · exact nonneg x
  | cons g gs ih =>
    simp only [distinct,Bool.and_eq_true,beq_iff_eq] at ok
    have later := ih (fun a h => covered a (List.mem_cons_of_mem _ h)) _ ok.2
    obtain ⟨x,inside,cost⟩ := covered g List.mem_cons_self
    have free : used.testBit x.val.val = false := by
      have h := congrArg (fun u : ℕ => u.testBit x.val.val) ok.1
      simpa only [Nat.testBit_and,inside,Bool.true_and,Nat.zero_testBit] using h
    let gain (y : Members r m) := if used.testBit y.val.val then 0 else slack y
    let rest (y : Members r m) := if (g.support ||| used).testBit y.val.val then 0 else slack y
    have pos (y : Members r m) : 0 ≤ gain y - rest y := by
      cases a : used.testBit y.val.val <;> cases b : g.support.testBit y.val.val <;>
        simp [gain,rest,Nat.testBit_or,a,b,nonneg y]
    have here : 2*(g.loss : ℤ) ≤ ∑ y, (gain y - rest y) := by
      apply le_trans _ (single_le_sum (f:=fun y => gain y - rest y)
        (fun y _ => pos y) (mem_univ x))
      simpa only [gain,rest,free,Nat.testBit_or,inside,Bool.true_or,if_true,
        Bool.false_eq_true,if_false,sub_zero] using cost
    rw [sum_sub_distrib] at here
    change _ ≤ ∑ y, rest y at later
    rw [List.map_cons,List.sum_cons,Nat.cast_add]
    change 2*((g.loss : ℤ) + _) ≤ ∑ y, gain y
    linarith only [later,here]

private theorem excess_read (r k m : ℕ) :
    excess r k m = (∑ x : Members r m, (peak (cachedField k x.val) : ℤ)) -
      6 * Fintype.card (Members r m) := by
  have h := total_members m (fun x : Cells r => (peak (cachedField k x) : ℤ) - 6)
  rw [sum_sub_distrib,sum_const,card_univ,nsmul_eq_mul,mul_comm _ (6 : ℤ)] at h
  rw [←h,excess,List.sum_ofFn,total]
  apply sum_congr rfl
  intro x _
  cases v : m.testBit x.val <;> simp [switch,v]

set_option maxHeartbeats 1000000 in
theorem rejects (patterns : Patterns r) (all : Holds verifiedTest 0 32768)
    (rep : Represents r k m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (gs : List (Group r)) (ok : paid k m gs = true) (high : GraphRelabel.High i j f) : False := by
  obtain ⟨T,cuts,large⟩ := high_pairs rep chart rank high
  let slack (x : Members r m) := 2*(peak (cachedField k x.val) : ℤ) - paired i j f (T x.val)
  have small (x : Cells r) : cachedField k x < 32768 := by
    rw [cachedField_eq]
    exact field_small _ _
  have pos (x : Members r m) : 0 ≤ slack x :=
    sub_nonneg.mpr (peak_bound i j f all (small _) _ (cuts x.val x.property))
  simp only [paid,Bool.and_eq_true,decide_eq_true_eq] at ok
  have each (g : Group r) (hg : g ∈ gs) :
      ∃ x : Members r m, g.support.testBit x.val.val = true ∧ 2*(g.loss : ℤ) ≤ slack x := by
    have test := List.all_eq_true.mp ok.1.1 g hg
    simp only [valid,Bool.and_eq_true] at test
    have row (z : Fin g.size) := Bool.and_eq_true_iff.mp
      (List.all_eq_true.mp test.2 z (List.mem_finRange z))
    obtain ⟨z,bad⟩ := odd i j (cachedField k ∘ g.address)
      (cycle_of_dual patterns rep chart rank) (T ∘ g.address)
      (fun z => cuts _ (row z).1) test.1
    have critical := (row z).2
    simp only [Bool.or_eq_true,Bool.and_eq_true,beq_iff_eq] at critical
    rcases critical with zero | full
    · exact (bad (by rw [zero,pairing_zero])).elim
    refine ⟨⟨g.address z,(row z).1⟩,full.1,?_⟩
    apply le_sub_iff_add_le.mpr
    rw [add_comm]
    exact signed_loss i j f all (small _) _ (cuts _ (row z).1) full.2 bad
  have cost := distinct_sum slack pos gs each 0 ok.1.2
  simp only [Nat.zero_testBit,Bool.false_eq_true,if_false,slack,
    sum_sub_distrib,←Finset.mul_sum] at cost
  have excessPaid := ok.2
  rw [excess_read] at excessPaid
  linarith only [cost,excessPaid,large]

end Levine.LocalDoubleCut.Polar
