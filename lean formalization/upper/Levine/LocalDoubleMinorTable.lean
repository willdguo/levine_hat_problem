import Levine.LocalDoubleReuse

/-! The sixteen column patterns fit in one 240-bit table. A row updates
all sixteen slots with a single conjunction. Force each edge index before
applying the column formula so witnesses that name the same column can
share the result. The same trick applies to cut addresses. -/
namespace Levine.LocalDoubleCut.MinorTable

open PhysicalCutMasks PhysicalMinorReceipt LocalStarPrice
open private largest from Levine.LocalDoubleMinors
open private edgeMask from Levine.PhysicalMinorReceipt
open private conflicts rowSet agrees bans from Levine.PhysicalMinorRoster
open private unitsFirst simple from Levine.LocalDoublePackedMinor
open private gate group from Levine.LocalDoubleCached

variable {r : ℕ}

private def force (x : ℕ) (f : ℕ → ℕ) :=
  match x with
  | 0 => f 0
  | k+1 => f (k+1)

private theorem force_eq (x : ℕ) (f : ℕ → ℕ) : force x f = f x := by
  cases x <;> rfl

private def normalize {n : ℕ} [NeZero n] (f : Fin n → ℕ) (x : Fin n) :=
  force x.val (fun i => f (Fin.ofNat n i))

private theorem normalize_eq {n : ℕ} [NeZero n] (f : Fin n → ℕ) : normalize f = f := by
  funext x
  rw [normalize, force_eq]
  exact congrArg f (Fin.ext (Nat.mod_eq_of_lt x.isLt))

private def copies : ℕ → ℕ
  | 0 => 0
  | n+1 => 2^15 * copies n + 1

private theorem copy_bit (w n i j : ℕ) (wi : w < 2^15) (hi : i < n) (hj : j < 15) :
    (copies n * w).testBit (15*i+j) = w.testBit j := by
  induction n generalizing i with
  | zero => omega
  | succ n ih =>
    rw [copies, Nat.add_mul, Nat.mul_assoc, Nat.one_mul, Nat.testBit_two_pow_mul_add _ wi]
    cases i with
    | zero => simp [hj]
    | succ i =>
      rw [if_neg (show ¬15*(i+1)+j < 15 by omega), show 15*(i+1)+j-15 = 15*i+j by omega]
      exact ih i (by omega)

private def flip (t : Fin 4) :=
  ![0x1fffc0007fff0001fffc0007fff0001fffc0007fff0001fffc0007fff,
    0x3fffffff00000003fffffff00000003fffffff00000003fffffff,
    0xfffffffffffffff000000000000000fffffffffffffff,
    0xffffffffffffffffffffffffffffff] t

private def slot (z : ℕ) (x : Fin 16) := (z >>> (15*x.val)) % 2^15

private theorem flip_ok : ∀ (t : Fin 4) (x : Fin 16),
    slot (flip t) x = if x.val.testBit t.val then 0 else 2^15-1 := by
  decide +kernel

private theorem flip_bit (t : Fin 4) (x : Fin 16) (j : ℕ) (hj : j < 15) :
    (flip t).testBit (15*x.val+j) = !(x.val.testBit t.val) := by
  have h := congrArg (fun n : ℕ => n.testBit j) (flip_ok t x)
  cases h' : x.val.testBit t.val <;>
    simpa only [slot, Nat.testBit_mod_two_pow, Nat.testBit_shiftRight, h', decide_eq_true hj,
      Bool.true_and, if_false, if_true, Bool.false_eq_true, Nat.testBit_two_pow_sub_one,
      Nat.zero_testBit] using h

/-- Each of the sixteen slots starts with all fifteen edges. A row
keeps the edges where its bit agrees with the slot number. -/
private def table (rows : Fin 4 → ℕ) : List (Fin 4) → ℕ
  | [] => 2^240-1
  | t::ts => ((copies 16 * (rows t % 2^15)) ^^^ flip t) &&& table rows ts

private theorem read_bit (rows : Fin 4 → ℕ) (x : Fin 16) (ts : List (Fin 4))
    (j : ℕ) (hj : j < 15) :
    (table rows ts).testBit (15*x.val+j) = (rowSet rows x ts).testBit j := by
  induction ts with
  | nil =>
    have hx := x.isLt
    rw [table,rowSet,Nat.testBit_two_pow_sub_one,Nat.testBit_two_pow_sub_one,
      decide_eq_true hj,decide_eq_true (show 15*x.val+j < 240 by omega)]
  | cons t ts ih =>
    rw [table, rowSet, Nat.testBit_and, Nat.testBit_and, ih, Nat.testBit_xor,
      copy_bit _ _ _ _ (Nat.mod_lt _ (show 0 < 2^15 by decide)) x.isLt hj, flip_bit _ _ _ hj,
      Nat.testBit_mod_two_pow, decide_eq_true hj, Bool.true_and]
    cases h : x.val.testBit t.val <;>
      simp only [if_false, if_true, Bool.false_eq_true, Nat.testBit_xor, Nat.testBit_two_pow_sub_one,
        decide_eq_true hj] <;> cases (rows t).testBit j <;> rfl

private theorem read_slot (rows : Fin 4 → ℕ) (x : Fin 16) (ts : List (Fin 4)) :
    slot (table rows ts) x = rowSet rows x ts := by
  apply Nat.eq_of_testBit_eq
  intro j
  rw [slot, Nat.testBit_mod_two_pow, Nat.testBit_shiftRight]
  by_cases hj : j < 15
  · rw [decide_eq_true hj, Bool.true_and, read_bit _ _ _ _ hj]
  · rw [decide_eq_false hj, Bool.false_and]
    exact (Bool.eq_false_iff.mpr fun h => hj (agrees rows x ts j h).1).symm

private def reject (z : ℕ) : List (Fin 16) → ℕ
  | [] => 0
  | x::xs =>
    let others := reject z xs
    if slot z x == 0 then others else bans x ||| others

private theorem reject_eq (rows : Fin 4 → ℕ) (types : List (Fin 16)) :
    reject (table rows (List.finRange 4)) types = conflicts rows types := by
  induction types with
  | nil => rfl
  | cons x xs ih => rw [reject,conflicts,ih,read_slot]

private def axis (t : Fin 4) : Fin 16 :=
  ⟨2^t.val, Nat.pow_lt_pow_right (by decide : 1 < 2) t.isLt⟩

private def validRows (w : Witness r) (required z : ℕ) :=
  ((slot z 0 &&& edgeMask w.rest) == edgeMask w.rest) &&
    (List.finRange 4).all fun t =>
      required.testBit (w.rows t).val && (slot z (axis t)).testBit (w.units t).val

private theorem unit_tests (w : Witness r) (f : Cells r → ℕ) (req : ℕ)
    (h : validRows w req (table (f ∘ w.rows) (List.finRange 4)) = true) :
    (List.finRange 4).all (fun t => req.testBit (w.rows t).val && simple w f t) = true := by
  simp only [validRows, Bool.and_eq_true, beq_iff_eq, read_slot] at h
  have hit (t : Fin 4) := Bool.and_eq_true_iff.mp (List.all_eq_true.mp h.2 t (List.mem_finRange t))
  apply List.all_eq_true.mpr
  intro t _
  refine Bool.and_eq_true_iff.mpr ⟨(hit t).1, Bool.and_eq_true_iff.mpr ⟨beq_iff_eq.mpr ?_, ?_⟩⟩
  · apply Nat.eq_of_testBit_eq
    intro j
    rw [Nat.testBit_and,Nat.zero_testBit]
    cases b : (edgeMask w.rest).testBit j with
    | false => exact Bool.and_false _
    | true =>
      have good := congrArg (fun m : ℕ => m.testBit j) h.1
      simp only [Nat.testBit_and, b, Bool.and_true] at good
      have sel := (agrees _ _ _ _ good).2 t (List.mem_finRange t)
      rw [Bool.and_true]
      exact sel.trans (Nat.zero_testBit _)
  · apply List.all_eq_true.mpr
    intro a _
    have sel := (agrees _ _ _ _ (hit a).2).2 t (List.mem_finRange t)
    apply beq_iff_eq.mpr
    simp only [Function.comp_apply] at sel
    rw [sel]
    change (2^a.val : ℕ).testBit t.val = _
    rw [Nat.testBit_two_pow, Bool.eq_iff_iff, decide_eq_true_eq, beq_iff_eq]
    exact ⟨fun ht => (Fin.ext ht).symm, fun ht => congrArg Fin.val ht.symm⟩

private def verifies (k : ℕ) (a : Witness.Receipt r) (types : List (Fin 16)) :=
  let w := a.witness
  let f := normalize (cachedField (r:=r) k)
  let m := largest a
  let cols := normalize (edgeColumn (ChartPackedColumns.normal r) f)
  let z := table (f ∘ w.rows) (List.finRange 4)
  ((a.required &&& m) == a.required) &&
   validRows w a.required z &&
   ((m &&& Witness.touches cols (unitsFirst w)) == m) &&
   (f 0 == 0) &&
   (reject z types == 33554431)

private theorem gate_of_verifies (k : ℕ) (a : Witness.Receipt r) (types : List (Fin 16))
    (h : verifies k a types = true) : gate k a types = true := by
  simp only [verifies, normalize_eq, reject_eq, Bool.and_eq_true] at h
  simp only [gate, Bool.and_eq_true]
  obtain ⟨⟨⟨⟨req, good⟩, covered⟩, first⟩, ban⟩ := h
  exact ⟨⟨⟨⟨req,unit_tests _ _ _ good⟩,covered⟩,first⟩,ban⟩

private def many (k : ℕ) : List (Witness.Receipt r) → List (List (Fin 16)) → Bool
  | [], _ => true
  | _::_, [] => false
  | a::as, t::ts => verifies k a t && many k as ts

private theorem group_of_many (k : ℕ) (xs : List (Witness.Receipt r)) (ts : List (List (Fin 16)))
    (h : many k xs ts = true) : group k xs ts = true := by
  induction xs generalizing ts with
  | nil => rfl
  | cons a as ih =>
    cases ts with
    | nil => contradiction
    | cons t ts =>
      obtain ⟨first, rest⟩ := Bool.and_eq_true_iff.mp h
      exact Bool.and_eq_true_iff.mpr ⟨gate_of_verifies _ _ _ first, ih _ rest⟩

def test (L k : ℕ) (w : Receipt r) (ts : List (List (Fin 16))) :=
  decide (L ≤ MiddleRankCosts.lookup (SpaceCensus.Archive.basis r k) 0) &&
  w.prices.all (fun z => rawValid z.1 && z.2 == Reuse.budget (r:=r) k z.1) &&
  many k w.minors ts

theorem data {L k : ℕ} (w : Receipt r) (ts : List (List (Fin 16)))
    (ok : test L k w ts = true) : Fast.data L k w = true := by
  apply Fast.data_of_shared w ts
  obtain ⟨h₁, h₂⟩ := Bool.and_eq_true_iff.mp ok
  exact Bool.and_eq_true_iff.mpr ⟨h₁, group_of_many _ _ _ h₂⟩

end Levine.LocalDoubleCut.MinorTable
