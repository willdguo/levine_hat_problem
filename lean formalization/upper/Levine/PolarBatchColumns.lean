import Levine.PolarBatchGate
import Levine.LocalDoublePolarDual

/-! A block of 2^(r+4) bits encodes the cut space for one test.
An edge column is the same in each block, but each test may choose a
different cycle or cut. Every such choice must be valid in its block. -/

namespace Levine.LocalDoubleCut.Polar.Batch

open Anchor CutSpace GradientMask PhysicalCutMasks QuotientBridge SpaceCensus
open ChartWalsh.Lanes ChartWalshPrice.Adaptive
open GraphicMinor.Codes (fromNat vector)
open private stripe columns edges bit read_stripe from Levine.LocalDoublePolarDual

variable {r k p u m n : ℕ} {i j : Point → Fin n}

private theorem fits (r : ℕ) (e : Fin 15) : e.val < 2^(r+4) :=
  lt_of_lt_of_le (show e.val < 2^4 from Nat.lt_succ_of_lt e.isLt)
    (Nat.pow_le_pow_right (by decide) (by omega))

def summed (r k p h : ℕ) : List (Fin 15) → ℕ
  | [] => 0
  | e :: es =>
    (gate (r+4) p h e.val &&& tile (r+4) (stripe r k e) p) ^^^ summed r k p h es

private theorem summed_read (hu : u < 2^p) (x : Cells r) (k h : ℕ) (es : List (Fin 15)) :
    (summed r k p h es).testBit (2^(r+4)*u+x.val) =
      (columns r k (lane (r+4) u h) es).testBit x.val := by
  induction es with
  | nil => simp [summed,columns]
  | cons e es ih =>
    rw [summed, columns, Nat.testBit_xor, Nat.testBit_and, ih, read_tile hu x.isLt,
      read_gate hu x.isLt (fits r e)]
    cases h' : (lane (r+4) u h).testBit e.val <;> simp [Nat.testBit_xor]

def cycleTest (r k p m h : ℕ) := (m &&& summed r k p h edges) == 0

theorem cycle_of_test (patterns : Patterns r) (hu : u < 2^p)
    (rep : Represents r k (lane (r+4) u m) i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (h : ℕ) (ok : cycleTest r k p m h = true) :
    Cycle i j (lane (r+4) u h) := by
  apply cycle_of_dual patterns rep chart rank
  apply beq_iff_eq.mpr
  apply Nat.eq_of_testBit_eq
  intro x
  rw [Nat.testBit_and, Nat.zero_testBit]
  by_cases hx : x < 2^(r+4)
  · have eq := congrArg (fun z : ℕ => z.testBit (2^(r+4)*u+x)) (beq_iff_eq.mp ok)
    dsimp only at eq
    rw [Nat.testBit_and, Nat.zero_testBit, summed_read hu (⟨x,hx⟩ : Cells r)] at eq
    rw [read_lane _ _ _ hx]
    exact eq
  · simp [lane, Nat.testBit_mod_two_pow, hx]

def select (w p a : ℕ) : List (Fin w) → ℕ
  | [] => 2^(2^(w+p))-1
  | b :: bs =>
    let bad := gate w p a b.val ^^^ tile w (ChartPackedColumns.stripe w b.val) p
    let keep := select w p a bs
    keep ^^^ (keep &&& bad)

private theorem selected (hu : u < 2^p) (w a : ℕ) (bs : List (Fin w)) :
    (select w p a bs).testBit (2^w*u+(fromNat w (lane w u a)).val) = true := by
  let x := fromNat w (lane w u a)
  change (select w p a bs).testBit (2^w*u+x.val) = true
  induction bs with
  | nil =>
    rw [select, Nat.testBit_two_pow_sub_one, decide_eq_true_eq, pow_add]
    exact (Nat.add_lt_add_left x.isLt _).trans_le (by
      rw [← Nat.mul_succ]; exact Nat.mul_le_mul_left _ hu)
  | cons b bs ih =>
    have sb : b.val < 2^w := b.isLt.trans (Nat.lt_two_pow_self)
    have eq : x.val.testBit b.val = (lane w u a).testBit b.val := by
      simp [x, fromNat, Nat.testBit_mod_two_pow, b.isLt]
    simp only [select, Nat.testBit_xor, Nat.testBit_and, ih,
      read_gate hu x.isLt sb, read_tile hu x.isLt, ChartPackedColumns.stripe_bit b.isLt x.isLt, eq]
    simp

structure Cut where
  address : ℕ
  value : ℕ

def cutTest (r k p m : ℕ) (c : Cut) :=
  let ask := select (r+4) p c.address (List.finRange (r+4))
  (ask &&& m == ask) && (List.finRange 15).all fun e =>
    (ask &&& (gate (r+4) p c.value e.val ^^^ tile (r+4) (stripe r k e) p)) == 0

theorem actual_cut (patterns : Patterns r) (hu : u < 2^p)
    (rep : Represents r k (lane (r+4) u m) i j)
    (c : Cut) (ok : cutTest r k p m c = true) :
    ∃ X, signBits (lane (r+4) u c.value) = cutMap i j X := by
  let x := fromNat (r+4) (lane (r+4) u c.address)
  let read := fun v : ℕ => v.testBit (2^(r+4)*u+x.val)
  have hit := selected hu (r+4) c.address (List.finRange (r+4))
  obtain ⟨inside, agrees⟩ := Bool.and_eq_true_iff.mp ok
  have hm := congrArg read (beq_iff_eq.mp inside)
  dsimp only [read] at hm
  rw [Nat.testBit_and,hit,Bool.true_and,← read_lane _ _ _ x.isLt] at hm
  obtain ⟨X,eq⟩ := (rep x).mp hm
  refine ⟨X,?_⟩
  rw [eq]
  funext t
  obtain ⟨e,rfl⟩ := numbered.surjective t
  have h := congrArg read (beq_iff_eq.mp (List.all_eq_true.mp agrees e (List.mem_finRange e)))
  dsimp only [read] at h
  rw [Nat.testBit_and,hit,Bool.true_and,Nat.testBit_xor,read_gate hu x.isLt (fits r e),
    read_tile hu x.isLt,Nat.zero_testBit] at h
  have same := (by decide : ∀ a b : Bool, (a ^^ b) = false → a = b) _ _ h
  rw [←read_stripe patterns, signBits, cutBits, numbered.symm_apply_apply,same]
  rfl

end Levine.LocalDoubleCut.Polar.Batch
