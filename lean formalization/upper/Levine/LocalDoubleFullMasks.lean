import Levine.LocalDoubleFullGraph
import Levine.LocalDoubleFullRoster

/-! Test the possible graphic columns for every assignment of lifted
normals in parallel. Each bit of a column is affine in the assignment
address, so a small number of XORs determines its truth table. The
final mask keeps precisely the entries for which some roster entry
permits every column and no edge is a loop. -/

namespace Levine.LocalDoubleCut.Full

open Anchor CutSpace QuotientBridge PhysicalCutMasks RankSeven.Ambient
open GraphicMinor LocalDoubleCut.Grid SpaceCensus ChartPackedColumns
open GraphicMinor.Codes (Code xor fromNat)
open scoped Classical

set_option maxHeartbeats 1300000

variable {r d k n : ℕ}

private def full (d : ℕ) := 2^(2^d)-1

private theorem bit_full (x : Code d) : (full d).testBit x.val = true := by
  exact (Nat.testBit_two_pow_sub_one _ _).trans (decide_eq_true x.isLt)

private def toggle (d m : ℕ) (b : Bool) := if b then m ^^^ full d else m

private theorem toggle_bit (m : ℕ) (b : Bool) (x : Code d) :
    (toggle d m b).testBit x.val = (m.testBit x.val ^^ b) := by
  cases b <;> simp [toggle,Nat.testBit_xor,bit_full x]

private def axis (d j : ℕ) := if j < d then stripe d j else 0

private theorem axis_bit (j : ℕ) (x : Code d) :
    (axis d j).testBit x.val = x.val.testBit j := by
  unfold axis
  split
  · exact stripe_bit ‹_› x.isLt
  · rename_i ge
    rw [Nat.zero_testBit,Nat.testBit_lt_two_pow
      (x.isLt.trans_le (Nat.pow_le_pow_right (by decide) (by omega : d ≤ j)))]

private def component (r d j : ℕ) : List ℕ → ℕ
  | [] => 0
  | a :: rest => axis d (a*r+j) ^^^ component r d j rest

private theorem component_bit (x : Code d) (j : Fin r) (blocks : List ℕ) :
    (component r d j.val blocks).testBit x.val = (combine r x blocks).val.testBit j.val := by
  induction blocks with
  | nil => simp [component,combine,fromNat]
  | cons a blocks ih =>
    rw [component,Nat.testBit_xor,axis_bit,ih,combine]
    simp only [Codes.xor,fromNat,Nat.testBit_xor,Nat.testBit_mod_two_pow,
      decide_eq_true j.isLt,Bool.true_and,Nat.testBit_shiftRight]

private def wrong (t : Table r d) (e : Fin 15) (s : Code r) (j : Fin r) :=
  toggle d (component r d j.val (t.route e).blocks)
    ((xor (t.base e) s).val.testBit j.val)

private theorem wrong_bit (t : Table r d) (e : Fin 15) (s : Code r) (j : Fin r) (x : Code d) :
    (wrong t e s j).testBit x.val = ((t.column x e).val.testBit j.val ^^ s.val.testBit j.val) := by
  rw [wrong,toggle_bit,component_bit]
  simp only [Table.column,Codes.xor,Nat.testBit_xor]
  exact (by decide : ∀ a b c : Bool, (a ^^ (b ^^ c)) = ((b ^^ a) ^^ c)) _ _ _

private def union {α : Type} (f : α → ℕ) : List α → ℕ
  | [] => 0
  | z :: zs => f z ||| union f zs

private theorem union_bit {α : Type} (f : α → ℕ) (zs : List α) (j : ℕ) :
    (union f zs).testBit j = true ↔ ∃ z ∈ zs, (f z).testBit j = true := by
  induction zs with
  | nil => simp [union]
  | cons z zs ih => simp [union,Nat.testBit_or,ih]

private def occurs (t : Table r d) (s : Code r) :=
  union (fun e => full d ^^^ union (wrong t e s) (List.finRange r)) (List.finRange 15)

private theorem occurs_bit (t : Table r d) (s : Code r) (x : Code d)
    (h : (occurs t s).testBit x.val = true) :
    ∃ e, t.column x e = s := by
  obtain ⟨e,_,yes⟩ := (union_bit _ _ _).mp h
  refine ⟨e, Codes.vector_injective ?_⟩
  funext j
  change (if (t.column x e).val.testBit j.val then (1 : Bit) else 0) =
    (if s.val.testBit j.val then 1 else 0)
  by_cases same : (t.column x e).val.testBit j.val = s.val.testBit j.val
  · rw [same]
  · have bad : (wrong t e s j).testBit x.val = true := by
      rw [wrong_bit]
      revert same
      cases (t.column x e).val.testBit j.val <;> cases s.val.testBit j.val <;> decide
    have hit := (union_bit (wrong t e s) (List.finRange r) x.val).mpr
      ⟨j,List.mem_finRange _,bad⟩
    rw [Nat.testBit_xor,bit_full,hit] at yes
    contradiction

private def consistent (t : Table 4 d) (m : ℕ) :=
  full d ^^^ union (fun s : Code 4 => if s.val = 0 ∨ m.testBit s.val = false
    then occurs t s else 0) (List.finRange 16)

def permitted (t : Table 4 d) := union (consistent t) Roster.masks

theorem permitted_of_model {t : Table 4 d} {i j : Point → Fin n} {ss : List Label} {x : Code d}
    (ok : t.valid k ss = true)
    (model : Models (physicalSpace (r:=4) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 4 k))
    (rank : Module.finrank Bit (decode (Archive.basis 4 k)) = 4)
    (distinct : ∀ v, i v ≠ j v) : (permitted t).testBit x.val = true := by
  obtain ⟨a,b,c,u,hit⟩ := graphic ok model chart rank
  obtain ⟨m,mem,hm⟩ := Roster.covers a b c u
  refine (union_bit _ _ _).mpr ⟨m,mem,?_⟩
  rw [consistent, Nat.testBit_xor, bit_full]
  suffices miss : (union (fun s : Code 4 => if s.val = 0 ∨ m.testBit s.val = false
      then occurs t s else 0) (List.finRange 16)).testBit x.val ≠ true by
    rw [Bool.eq_false_iff.mpr miss]; rfl
  intro bad
  obtain ⟨s,_,yes⟩ := (union_bit _ _ _).mp bad
  split at yes
  · rename_i excluded
    obtain ⟨e,rfl⟩ := occurs_bit _ _ _ yes
    rcases excluded with zero | absent
    · exact nonzero ok model chart distinct e (Fin.ext zero)
    · have h := congrArg (fun z : ℕ => z.testBit (t.column x e).val) hm
      dsimp only at h
      rw [Nat.testBit_and,hit e,absent] at h
      contradiction
  · simp at yes

end Levine.LocalDoubleCut.Full
