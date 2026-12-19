import Levine.LocalDoubleContraction
import Levine.LocalDoubleFullMasks

/-! Express each column after setting the chosen edges to zero. A hint
lists some pivot edges to add to the original column and some lifted
normals to add next. Checking the low four bits are gone suffices.
The remaining four bits describe the edge on the contracted graph. -/

namespace Levine.LocalDoubleCut.Contraction

open Anchor CutSpace QuotientBridge PhysicalCutMasks RankSeven.Ambient RankEight.Fourier
open GraphicMinor LocalDoubleCut.Grid SpaceCensus
open GraphicMinor.Codes (Code xor vector word)
open private edge_pair from Levine.PhysicalCutEdgeColumns
open private vanish from Levine.LocalDoubleFullColumns
open private full bit_full union union_bit occurs occurs_bit from Levine.LocalDoubleFullMasks
open scoped Classical BigOperators

set_option maxHeartbeats 1250000

variable {q d k n : ℕ} {i j : Point → Fin n} {ss : List Label} {x : Code d}

structure Frame (q d : ℕ) where
  pivots : Fin q → Fin 15
  added : Fin 15 → List (Fin q)
  table : Full.Table 4 d

def changeKey (f : Fin q → Fin 15) (k : ℕ) (a : Cells 4) : List (Fin q) → Cells 4
  | [] => a
  | j :: js => xor (edgeKey (field k) (f j)) (changeKey f k a js)

def Frame.valid (k : ℕ) (ss : List Label) (t : Frame q d) :=
  (List.finRange 15).all fun e =>
    changeKey t.pivots k (edgeKey (field k) e) (t.added e) ==
      cell (labelSum ss (t.table.route e).blocks) (t.table.base e)

private theorem read_key (k : ℕ) (z : Quotient.Cube 8) (e : Fin 15) :
    pairing (vector (edgeKey (r:=4) (field k) e)) z = packed 4 k z (numbered e) := by
  simpa only [Codes.vector_word] using edge_pair (r:=4) (field k) (field_read k) e (word z)

private theorem changed (f : Fin q → Fin 15) (z : Quotient.Cube 8)
    (zero : ∀ a, packed 4 k z (numbered (f a)) = 0) (a : Cells 4) (js : List (Fin q)) :
    pairing (vector (changeKey f k a js)) z = pairing (vector a) z := by
  induction js with
  | nil => rfl
  | cons p ps ih =>
    rw [changeKey, Codes.vector_xor, show ∀ a b : Quotient.Cube 8,
        pairing (a+b) z = pairing a z + pairing b z from
      fun _ _ => by simp [pairing, Quotient.dot, add_mul, Finset.sum_add_distrib],
      read_key,zero,zero_add,ih]

variable {t : Frame q d}

theorem Frame.read (ok : t.valid k ss = true)
    (model : Models (physicalSpace (r:=4) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 4 k))
    (X : Fin n → Bit) (zero : ∀ a, cutMap i j X (numbered (t.pivots a)) = 0) :
    ∃ y, ∀ e, cutMap i j X (numbered e) = pairing (vector (t.table.column x e)) y := by
  have hc : coordinates (cutMap i j X) ∈ decode (Archive.basis 4 k) := by
    rw [← chart]
    exact LinearMap.mem_range_self (projected i j) X
  obtain ⟨z,hz⟩ := (packed_range (r:=4) (k:=k) _).mpr hc
  refine ⟨tail z,fun e => ?_⟩
  let a := changeKey t.pivots k (edgeKey (field k) e) (t.added e)
  let blocks := (t.table.route e).blocks
  let b := cell (labelSum ss blocks) (combine 4 x blocks)
  have relation : a = cell (labelSum ss blocks) (t.table.base e) :=
    beq_iff_eq.mp (List.all_eq_true.mp ok e (List.mem_finRange e))
  have sum : xor a b = cell 0 (t.table.column x e) := by
    rw [relation]
    unfold b
    rw [xor_cell,show xor (labelSum ss blocks) (labelSum ss blocks) = 0
      from Fin.ext (Nat.xor_self _)]
    rfl
  have inside : packed 4 k z ∈ LinearMap.range (cutMap i j) := ⟨X,hz.symm⟩
  have vz : pairing (vector b) z = 0 :=
    (mem_orthogonal _ _).mp (computed_normal _ model blocks) z inside
  have va : pairing (vector a) z = cutMap i j X (numbered e) := by
    have kill (j : Fin q) : packed 4 k z (numbered (t.pivots j)) = 0 := by rw [hz, zero]
    unfold a
    rw [changed _ _ kill, read_key, hz]
  rw [← vanish, ← sum, Codes.vector_xor,
    show pairing (vector a + vector b) z = pairing (vector a) z + pairing (vector b) z by
      simp [pairing, Quotient.dot, add_mul, Finset.sum_add_distrib], vz, add_zero, va]

/-- A contracted edge can turn into a loop, so a zero column is allowed. -/
private def fits (t : Full.Table 4 d) (m : ℕ) :=
  full d ^^^ union (fun s : Code 4 => if m.testBit s.val = false
    then occurs t s else 0) (List.finRange 16)

def Frame.permitted (t : Frame q d) := union (fits t.table) Full.Roster.masks

theorem Frame.live (ok : t.valid k ss = true)
    (model : Models (physicalSpace (r:=4) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 4 k))
    (dim : Module.finrank Bit (LinearMap.range (cutMap i j)) = 4+q) :
    t.permitted.testBit x.val = true := by
  obtain ⟨m,mem,hit⟩ := graphic (fun a => numbered (t.pivots a)) dim (Frame.read ok model chart)
  refine (union_bit _ _ _).mpr ⟨m,mem,?_⟩
  rw [fits, Nat.testBit_xor, bit_full]
  suffices miss : (union (fun s : Code 4 => if m.testBit s.val = false then occurs t.table s else 0)
      (List.finRange 16)).testBit x.val ≠ true by
    rw [Bool.eq_false_iff.mpr miss]; rfl
  intro bad
  obtain ⟨s,_,yes⟩ := (union_bit _ _ _).mp bad
  split at yes
  · rename_i excluded
    obtain ⟨e,rfl⟩ := occurs_bit _ _ _ yes
    have a := hit e
    rw [Codes.word_vector, excluded] at a
    contradiction
  · simp at yes

end Levine.LocalDoubleCut.Contraction
