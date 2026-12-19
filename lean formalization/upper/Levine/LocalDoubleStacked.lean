import Levine.LocalDoubleFrameBatch
import Levine.LocalDoubleRosterSparse

/-! A single pass over the graphic roster for all contractions of one
image. First stack the four projected coordinates of each edge, giving
each contraction a block of bits. Computing the sixteen occupancy masks
after this step shares both the label comparisons and the roster test. -/
namespace Levine.LocalDoubleCut.Full.Stacked

open GraphicMinor.Codes (Code)
open private union union_bit full bit_full from Levine.LocalDoubleFullMasks
open private stack stack_get intersect within all_blocks from Levine.LocalDoubleFrameBatch

variable {α : Type} {d : ℕ}

abbrev Columns := Fin 15 → Fin 4 → ℕ

private def occurs (top : ℕ) (c : Columns) (s : Code 4) :=
  union (fun e => top ^^^ union (fun u : Fin 4 =>
    if s.val.testBit u.val then c e u ^^^ top else c e u) (List.finRange 4))
    (List.finRange 15)

def pass (top : ℕ) (c : Columns) := Roster.sparse top (occurs top c)

private theorem union_at (s : List α) (f g : α → ℕ) (i j : ℕ)
    (h : ∀ a, (f a).testBit i = (g a).testBit j) :
    (union f s).testBit i = (union g s).testBit j := by
  induction s with
  | nil => simp [union]
  | cons a s ih => rw [union,union,Nat.testBit_or,Nat.testBit_or,h a,ih]

private theorem pass_at (t t' : ℕ) (f g : Columns) (i j : ℕ)
    (ht : t.testBit i = t'.testBit j)
    (h : ∀ e u, (f e u).testBit i = (g e u).testBit j) :
    (pass t f).testBit i = (pass t' g).testBit j := by
  rw [pass,pass,Roster.sparse_eq,Roster.sparse_eq]
  apply union_at
  intro m
  rw [Nat.testBit_xor,Nat.testBit_xor,ht]
  congr 1
  apply union_at
  intro s
  by_cases present : m.testBit s.val = true
  · simp [present]
  simp only [if_neg present,occurs]
  apply union_at
  intro e
  rw [Nat.testBit_xor,Nat.testBit_xor,ht]
  congr 1
  apply union_at
  intro u
  cases s.val.testBit u.val <;> simp [Nat.testBit_xor,h,ht]

def joint (d : ℕ) (ps : List α) (f : α → Columns) :=
  pass (2^(2^d*ps.length)-1) (fun e u => stack d (fun p => f p e u) ps)

theorem joint_at (ps : List α) (f : α → Columns) (x : Code d) (a : ℕ)
    (ha : a < ps.length) :
    (joint d ps f).testBit (x.val + 2^d*a) = (pass (full d) (f ps[a])).testBit x.val := by
  unfold joint
  refine pass_at _ _ _ _ _ _ ?_ (fun e u => stack_get _ ps x a ha)
  rw [Nat.testBit_two_pow_sub_one,decide_eq_true (within x ha),bit_full]

theorem intersect_iff (n z : ℕ) (x : Code d) :
    (intersect d n z).testBit x.val = true ↔ ∀ i < n, z.testBit (x.val + 2^d*i) = true := by
  refine ⟨?_,all_blocks _ _ x⟩
  intro h i
  induction n generalizing z i with
  | zero => simp
  | succ n ih =>
    intro hi
    rw [intersect,Nat.testBit_and,Bool.and_eq_true] at h
    cases i with
    | zero => simpa using h.1
    | succ i =>
      have eq := ih _ h.2 i (Nat.lt_of_succ_lt_succ hi)
      rw [Nat.testBit_shiftRight,Nat.add_comm] at eq
      rw [Nat.mul_succ,←Nat.add_assoc,eq]

theorem intersect_high (d n z i : ℕ) (hi : 2^d ≤ i) : (intersect d n z).testBit i = false := by
  induction n generalizing z with
  | zero => simp [intersect,full,Nat.testBit_two_pow_sub_one,Nat.not_lt.mpr hi]
  | succ n ih => simp [intersect,Nat.testBit_and,ih]

/-- The pivot applies only to lifts where its independence condition holds. -/
private def blocked (d : ℕ) (gate : α → ℕ) (f : α → Columns) (p : α) :=
  gate p &&& (full d ^^^ pass (full d) (f p))

def reject (d : ℕ) (ps : List α) (gate : α → ℕ) (f : α → Columns) :=
  if ps.all (fun p => decide (gate p < 2^(2^d))) then
    let ignore := (2^(2^d*ps.length)-1) ^^^ stack d gate ps
    full d ^^^ intersect d ps.length (ignore ||| joint d ps f)
  else union (blocked d gate f) ps

theorem reject_eq (d : ℕ) (ps : List α) (gate : α → ℕ) (f : α → Columns) :
    reject d ps gate f = union (fun p => gate p &&& (full d ^^^ pass (full d) (f p))) ps := by
  unfold reject
  split
  case isFalse => rfl
  rename_i valid
  apply Nat.eq_of_testBit_eq
  intro j
  by_cases low : j < 2^d
  · let x : Code d := ⟨j,low⟩
    change (full d ^^^ _).testBit x.val = (union _ ps).testBit x.val
    rw [Nat.testBit_xor,bit_full]
    apply Bool.eq_iff_iff.mpr
    rw [union_bit]
    suffices aux : ∀ (a : ℕ) (ha : a < ps.length),
        (((2^(2^d*ps.length)-1) ^^^ stack d gate ps) ||| joint d ps f).testBit
          (x.val + 2^d*a) = true ↔
          (blocked d gate f ps[a]).testBit x.val ≠ true by
      rw [(by decide : ∀ b : Bool, (true ^^ b) = true ↔ b ≠ true) _,Ne,intersect_iff]
      constructor
      · intro bad
        apply Classical.byContradiction
        intro h
        apply bad
        exact fun a ha => (aux a ha).mpr (fun fresh => h ⟨ps[a],List.getElem_mem ha,fresh⟩)
      · rintro ⟨p,hp,yes⟩ all
        obtain ⟨a,ha,rfl⟩ := List.mem_iff_getElem.mp hp
        exact (aux a ha).mp (all a ha) yes
    intro a ha
    rw [Nat.testBit_or,Nat.testBit_xor,Nat.testBit_two_pow_sub_one,
      decide_eq_true (within x ha),stack_get _ _ _ _ ha,joint_at _ _ _ _ ha,
      blocked,Nat.testBit_and,Nat.testBit_xor,bit_full]
    cases (gate ps[a]).testBit x.val <;>
      cases (pass (full d) (f ps[a])).testBit x.val <;> decide
  · rw [Nat.testBit_xor,intersect_high _ _ _ _ (Nat.le_of_not_lt low)]
    simp only [full,Nat.testBit_two_pow_sub_one,decide_eq_false low,Bool.false_xor]
    symm
    apply Bool.eq_false_iff.mpr
    intro hit
    obtain ⟨p,hp,h⟩ := (union_bit _ _ _).mp hit
    have bound := of_decide_eq_true (List.all_eq_true.mp valid p hp)
    have lt := Nat.lt_of_lt_of_le bound
      (Nat.pow_le_pow_right (by decide : 0 < 2) (Nat.le_of_not_lt low))
    rw [Nat.testBit_and,Nat.testBit_lt_two_pow lt] at h
    contradiction

end Levine.LocalDoubleCut.Full.Stacked
