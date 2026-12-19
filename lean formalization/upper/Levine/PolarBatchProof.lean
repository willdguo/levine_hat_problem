import Levine.PolarBatchColumns
import Levine.PolarColumns
import Levine.ChartWalshSpaces

/-! Check a family of linear combinations of endpoint equations.
The coefficients cancel separately in each cut space. The constants
have odd parity in each space. -/

namespace Levine.LocalDoubleCut.Polar.Batch

open Anchor CutSpace GradientMask PhysicalCutMasks QuotientBridge SpaceCensus
open ChartWalsh.Lanes ChartWalshPrice.Adaptive
open private piece coefficient literal combine from Levine.LocalDoublePolar
open private edges bit from Levine.LocalDoublePolarDual
open scoped BigOperators

variable {s r k p u m n : ℕ} {i j : Point → Fin n}

private theorem lane_xor (w u a b : ℕ) :
    lane w u (a ^^^ b) = lane w u a ^^^ lane w u b := by
  apply Nat.eq_of_testBit_eq
  intro e
  simp only [lane, Nat.testBit_mod_two_pow, Nat.testBit_shiftRight, Nat.testBit_xor]
  cases decide (e < 2^w) <;> simp

private theorem lane_and (w u a b : ℕ) :
    lane w u (a &&& b) = lane w u a &&& lane w u b := by
  apply Nat.eq_of_testBit_eq
  intro e
  simp only [lane, Nat.testBit_mod_two_pow, Nat.testBit_shiftRight, Nat.testBit_and]
  cases decide (e < 2^w) <;> simp

@[simp] private theorem lane_zero (w u : ℕ) : lane w u 0 = 0 := by simp [lane]

private def extract (w u : ℕ) (e : Equation s) : Equation s :=
  ⟨e.left, e.right, lane w u e.cycle⟩

private theorem read_coefficient (w u : ℕ) (values : Fin s → ℕ) (es : List (Equation s))
    (a : Fin s) :
    coefficient (fun t => lane w u (values t)) (es.map (extract w u)) a =
      lane w u (coefficient values es a) := by
  induction es with
  | nil => simp [coefficient]
  | cons e es ih =>
    simp only [List.map_cons, coefficient, ih, piece, extract, lane_xor]
    split_ifs <;> simp only [lane_and,lane_zero]

def terms (values : Fin s → ℕ) : List (Equation s) → ℕ
  | [] => 0
  | e :: es =>
    (e.cycle &&& values e.left &&& values e.right) ^^^ terms values es

private theorem read_terms (w u : ℕ) (values : Fin s → ℕ) (es : List (Equation s)) :
    ((es.map (extract w u)).map (literal (fun t => lane w u (values t)))).sum =
      parity (lane w u (terms values es)) := by
  induction es with
  | nil => simp [terms, read_parity, signBits, cutBits]
  | cons e es ih =>
    rw [List.map_cons, List.map_cons, List.sum_cons, ih, terms, lane_xor, Packed.parity_xor,
      lane_and, lane_and]
    rfl

def foldBits (v : ℕ) : List (Fin 15) → ℕ
  | [] => 0
  | e :: es => (v >>> e.val) ^^^ foldBits v es

private theorem read_fold (r u v : ℕ) (es : List (Fin 15)) :
    bit ((foldBits v es).testBit (2^(r+4)*u)) =
      (es.map (fun e => signBits (lane (r+4) u v) (numbered e))).sum := by
  induction es with
  | nil => simp [foldBits,bit]
  | cons e es ih =>
    have add : ∀ a b : Bool, bit (a ^^ b) = bit a + bit b := by decide
    have small : e.val < 2^(r+4) :=
      lt_of_lt_of_le (show e.val < 2^4 from Nat.lt_succ_of_lt e.isLt)
        (Nat.pow_le_pow_right (by decide) (by omega))
    rw [foldBits, Nat.testBit_xor, add, ih, List.map_cons, List.sum_cons, Nat.testBit_shiftRight,
      signBits, cutBits, numbered.symm_apply_apply, read_lane _ _ _ small, Nat.add_comm e.val]
    rfl

def oddBits (w p v : ℕ) :=
  let base := tile w 1 p
  (foldBits v edges &&& base) == base

theorem odd_of_bits (hu : u < 2^p) {v : ℕ} (h : oddBits (r+4) p v = true) :
    parity (lane (r+4) u v) = 1 := by
  have high : (tile (r+4) 1 p).testBit (2^(r+4)*u) = true := by
    simpa using read_tile hu (Nat.two_pow_pos (r+4)) 1
  have hit := congrArg (fun x : ℕ => x.testBit (2^(r+4)*u)) (beq_iff_eq.mp h)
  dsimp only at hit
  rw [Nat.testBit_and, high, Bool.and_true] at hit
  have eq := read_fold r u v edges
  rw [hit, edges, List.map_ofFn, List.sum_ofFn] at eq
  rw [read_parity, ← Equiv.sum_comp numbered]
  exact eq.symm

structure System (s : ℕ) where
  cuts : Fin s → Cut
  eqs : List (Equation s)

def System.test (r k p m : ℕ) (sys : System s) :=
  let values := fun a => (sys.cuts a).value
  (List.finRange s).all (fun a => cutTest r k p m (sys.cuts a)) &&
    sys.eqs.all (fun e => cycleTest r k p m e.cycle) &&
    (List.finRange s).all (fun a => coefficient values sys.eqs a == 0) &&
    oddBits (r+4) p (terms values sys.eqs)

theorem excludes (patterns : Patterns r) (hu : u < 2^p)
    (rep : Represents r k (lane (r+4) u m) i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (sys : System s) (ok : sys.test r k p m = true) : False := by
  simp only [System.test, Bool.and_eq_true] at ok
  obtain ⟨⟨⟨cuts,cycles⟩,cancel⟩,odd⟩ := ok
  let values := fun a => (sys.cuts a).value
  let c := fun a => lane (r+4) u (values a)
  let es := sys.eqs.map (extract (r+4) u)
  have realized (a : Fin s) : ∃ X, signBits (c a) = cutMap i j X :=
    actual_cut patterns hu rep _ (List.all_eq_true.mp cuts a (List.mem_finRange a))
  choose X hx using realized
  have good (e : Equation s) (he : e ∈ es) : Cycle i j e.cycle := by
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp he
    exact cycle_of_test patterns hu rep chart rank _ (List.all_eq_true.mp cycles q hq)
  have zero (a : Fin s) : coefficient c es a = 0 := by
    rw [show coefficient c es a = _ from read_coefficient (r+4) u values sys.eqs a,
      show coefficient values sys.eqs a = 0 from
        beq_iff_eq.mp (List.all_eq_true.mp cancel a (List.mem_finRange a)), lane_zero]
  have one : (es.map (literal c)).sum = 1 :=
    (read_terms (r+4) u values sys.eqs).trans (odd_of_bits hu odd)
  have eq := combine i j c X hx es good
  simp only [zero, pairing_zero, Finset.sum_const_zero, one] at eq
  exact zero_ne_one eq

theorem safe (patterns : Patterns r) (sys : System s) (ok : sys.test r k p m = true) :
    Pivot.Spaces.Safe r k (fun a b => decide (a < 2^p) && (lane (r+4) a m == b)) := by
  intro n i j _ _ chart rank a b rep yes
  obtain ⟨ha,eq⟩ := Bool.and_eq_true_iff.mp yes
  rw [← beq_iff_eq.mp eq] at rep
  exact (excludes patterns (of_decide_eq_true ha) rep chart rank sys ok).elim

end Levine.LocalDoubleCut.Polar.Batch
