import Levine.PolarSectionBatch
import Levine.LocalDoubleFullGather
import Levine.ChartWalshFold
import Levine.SevenProductPackedSupport

/-! Verify all the row inequalities for one character at once.
Subtracting a candidate score from the upper table gives nonnegative
deficits. After adding a common offset, the sign bit of each 32-bit
field records whether the corresponding deficit covers the loss. -/

namespace Levine.LocalDoubleCut.Polar.Batch.Section

open Anchor CutSpace QuotientBridge GradientMask PhysicalCutMasks ChartWalsh.Lanes
open ChartWalshPrice.Adaptive PhysicalCutMasks.Exterior SevenProduct
open private stripe read_stripe from Levine.LocalDoublePolarDual
open private Common.row from Levine.PolarSectionBatch
open private term_read from Levine.PhysicalExteriorBounds
open private edges limits from Levine.PhysicalExteriorCertificates
open private price_eq from Levine.LocalDoublePolarWeighted
open private cap from Levine.LocalDoublePolarPaid

set_option maxHeartbeats 800000

variable {r k : ℕ}

private def covered (r k : ℕ) (p : Certificate) (loss : ℕ) (t : Fin 16) :=
  let delta := (p.upper : ℤ) - term (r:=r) p.edge (fastColumn r k) t
  let shifted := delta + ((Packed.marker : ℤ) - loss) * Packed.ones (2^(r+4))
  Full.gather (r+4) shifted.toNat

private theorem enough (patterns : Patterns r) (p : Certificate)
    (ok : ChartWalshPrice.shape r (fastColumn r k) p = true)
    (loss : ℕ) (small : loss ≤ Packed.marker) (t : Fin 16) (x : Cells r)
    (hit : (covered r k p loss t).testBit x.val = true) :
    Price.price p (cachedField k x &&& Quotient.simplexMask t.val) + loss ≤ p.top x := by
  have bound := (cap patterns p ok).2
  simp only [ChartWalshPrice.shape,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq,and_assoc] at ok
  obtain ⟨_,_,size,guarded,_⟩ := ok
  let z (y : Cells r) := p.top y - Exterior.score p.weight t (field k y) +
    ((Packed.marker : ℤ) - loss)
  have fits (y : Cells r) : 0 ≤ z y ∧ z y < Packed.wordBase := by
    have cap := bound y t
    rw [price_eq,cachedField_eq] at cap
    have nonneg := (limits p.weight (field k y) t).1
    have upper : p.top y < (Packed.marker : ℤ) := by
      change (Packed.digit p.upper y.val : ℤ) < (Packed.marker:ℤ)
      exact_mod_cast Packed.digit_small _ p.upper guarded y
    unfold z
    unfold Packed.marker Packed.wordBase at *
    omega
  have coded : (p.upper : ℤ) = Packed.vector (p.top (r:=r)) :=
    (Packed.decode_vector _ _ size).symm
  have code : (p.upper : ℤ) - term (r:=r) p.edge (fastColumn r k) t +
      ((Packed.marker : ℤ) - loss) * Packed.ones (2^(r+4)) = Packed.vector z := by
    unfold z
    rw [Packed.vector_add,Packed.vector_sub,Packed.constant,coded,fastColumn_eq patterns,
      term_read p.weight (field k) _ (ChartPackedColumns.columns_read r k) p.edge (edges p)]
  dsimp only [covered] at hit
  rw [code,Full.gather_bit _ x] at hit
  have large : Packed.marker ≤ Packed.digit (Packed.vector z).toNat x.val := by
    by_contra! h
    have read : (Packed.digit (Packed.vector z).toNat x.val).testBit 31 = true := by
      rw [digit_bit,decide_eq_true (by decide : 31 < 32),Bool.true_and]
      exact hit
    exact Bool.false_ne_true ((Nat.testBit_lt_two_pow (show
      Packed.digit (Packed.vector z).toNat x.val < 2^31 from h)).symm.trans read)
  have large' : (Packed.marker : ℤ) ≤ Packed.digit (Packed.vector z).toNat x.val :=
    by exact_mod_cast large
  rw [vector_digit _ fits x] at large'
  rw [price_eq,cachedField_eq]
  unfold z at large'
  omega

/-- A logical row representation, used only in the correctness proof.
The computation below reads the columns directly. -/
private def tabulate (f : ℕ → Bool) : ℕ → ℕ
  | 0 => 0
  | n+1 => (if f n then 2^n else 0) ||| tabulate f n

private theorem tabulate_bit (f : ℕ → Bool) (n j : ℕ) :
    (tabulate f n).testBit j = (decide (j < n) && f j) := by
  induction n with
  | zero => simp [tabulate]
  | succ n ih =>
    rw [tabulate,Nat.testBit_or,ih]
    rcases lt_trichotomy j n with lt | rfl | gt
    · cases f n <;> simp [lt,lt.ne',Nat.lt_succ_of_lt lt]
    · cases f j <;> simp
    · cases f n <;>
        simp [gt.ne,not_lt_of_ge gt.le,show ¬ j < n + 1 by omega]

private def rowAt (col : Fin 15 → ℕ) (j : ℕ) :=
  if h : j % 16 < 15 then (col ⟨_,h⟩).testBit (j / 16) else false

def Common.byCols (r loss : ℕ) (col : Fin 15 → ℕ) : Common :=
  ⟨loss,tabulate (rowAt col) (16*2^(r+4)),col⟩

private theorem row_bit (x : Cells r) (loss : ℕ) (col : Fin 15 → ℕ) (j : ℕ) :
    (Common.row (Common.byCols r loss col) x).testBit j =
      if h : j < 15 then (col ⟨_,h⟩).testBit x.val else false := by
  rw [Common.row,show 65536 = 2^16 by decide,Nat.testBit_mod_two_pow,Nat.testBit_shiftRight]
  by_cases h : j < 16
  · have hx := x.isLt
    have lt : 16*x.val+j < 16*2^(r+4) := by omega
    simp only [Common.byCols,tabulate_bit,decide_eq_true h,Bool.true_and,decide_eq_true lt]
    unfold rowAt
    rw [show (16*x.val+j)%16 = j by omega,show (16*x.val+j)/16 = x.val by omega]
  · simp [h,show ¬ j < 15 by omega]

def Common.parallel (r k : ℕ) (p : Certificate) (a : Common) :=
  decide (a.loss ≤ Packed.marker) &&
  (List.finRange 15).all (fun e =>
    (a.col e == 0) || (decide ((a.loss : ℤ) ≤ 2*p.edge e) &&
      ((a.col e &&& stripe r k e) == a.col e))) &&
  (List.finRange 16).all fun t =>
    let paid := covered r k p a.loss t
    (List.finRange 15).all fun e =>
      (Quotient.simplexMask t.val).testBit e.val || ((a.col e &&& paid) == a.col e)

private theorem included {v w x : ℕ} (on : v.testBit x = true)
    (eq : (v &&& w == v) = true) : w.testBit x = true := by
  have h := congrArg (fun a : ℕ => a.testBit x) (beq_iff_eq.mp eq)
  simpa only [Nat.testBit_and,on,Bool.true_and] using h

private theorem has_edge (patterns : Patterns r) (k : ℕ) (x : Cells r) (e : Fin 15)
    (on : (stripe r k e).testBit x.val = true) : (cachedField k x).testBit e.val = true := by
  have read := read_stripe patterns k e x
  rw [on,←field_read,signBits,cutBits,numbered.symm_apply_apply] at read
  rw [cachedField_eq]
  cases h : (field k x).testBit e.val with
  | false => rw [h] at read; exact (one_ne_zero read).elim
  | true => rfl

theorem Common.valid_of_parallel (patterns : Patterns r) {p : Certificate}
    {loss : ℕ} {col : Fin 15 → ℕ}
    (ok : ChartWalshPrice.shape r (fastColumn r k) p = true)
    (yes : (Common.byCols r loss col).parallel r k p = true) :
    (Common.byCols r loss col).valid r k p = true := by
  obtain ⟨first,columns⟩ := Bool.and_eq_true_iff.mp yes
  obtain ⟨small,tests⟩ := Bool.and_eq_true_iff.mp first
  apply List.all_eq_true.mpr
  intro x _
  have edge (e : Fin 15) (on : (col e).testBit x.val = true) :
      decide ((loss : ℤ) ≤ 2*p.edge e) = true ∧ (cachedField k x).testBit e.val = true := by
    have h := (List.all_eq_true.mp tests e (List.mem_finRange _))
    rcases Bool.or_eq_true_iff.mp h with zero | good
    · have hz : col e = 0 := beq_iff_eq.mp zero
      rw [hz,Nat.zero_testBit] at on
      contradiction
    obtain ⟨cost,sub⟩ := Bool.and_eq_true_iff.mp good
    exact ⟨cost,has_edge patterns k x e (included on sub)⟩
  refine Bool.and_eq_true_iff.mpr ⟨List.all_eq_true.mpr ?_,List.all_eq_true.mpr ?_⟩
  · intro e _
    change (!(col e).testBit x.val || ((Common.row (Common.byCols r loss col) x).testBit e.val &&
      decide ((loss : ℤ) ≤ 2*p.edge e))) = true
    rw [row_bit,dif_pos e.isLt]
    cases h : (col e).testBit x.val with
    | false => rfl
    | true => exact (edge e h).1
  intro t ht
  apply Bool.or_eq_true_iff.mpr
  by_cases hit : (covered r k p loss t).testBit x.val = true
  · exact .inr (decide_eq_true (enough patterns p ok loss (of_decide_eq_true small) t x hit))
  left
  apply beq_iff_eq.mpr
  apply Nat.eq_of_testBit_eq
  intro j
  rw [Nat.testBit_and,Nat.testBit_and,row_bit]
  by_cases h : j < 15
  · rw [dif_pos h]
    let e : Fin 15 := ⟨j,h⟩
    cases flag : (col e).testBit x.val with
    | false => rfl
    | true =>
      have check := List.all_eq_true.mp (List.all_eq_true.mp columns t ht) e (List.mem_finRange _)
      rcases Bool.or_eq_true_iff.mp check with mem | paid
      · rw [show (cachedField k x).testBit j = true from (edge e flag).2,
          show (Quotient.simplexMask t.val).testBit j = true from mem]
        rfl
      exact (hit (included flag paid)).elim
  · rw [dif_neg h]
    rfl

end Levine.LocalDoubleCut.Polar.Batch.Section
