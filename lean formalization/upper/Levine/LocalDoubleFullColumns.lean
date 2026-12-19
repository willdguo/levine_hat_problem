import Levine.ChartWalshModels
import Levine.ChartWalshColumns

/-! For a full four-dimensional image each edge key can be reduced
modulo the lifted normals to a column with four zero low bits. Thus
its value on a physical cut depends only on the quotient coordinates. -/

namespace Levine.LocalDoubleCut.Full

open Anchor CutSpace QuotientBridge PhysicalCutMasks RankSeven.Ambient RankEight.Fourier
open GraphicMinor LocalDoubleCut.Grid
open GraphicMinor.Codes (Code xor vector word)
open private cell_val from Levine.LocalDoubleGrid
open private edge_pair from Levine.PhysicalCutEdgeColumns
open scoped BigOperators Classical

set_option maxHeartbeats 900000

variable {r d k n : ℕ}

structure Table (r d : ℕ) where
  base : Fin 15 → Code r
  route : Fin 15 → Route d

def Table.valid (t : Table r d) (k : ℕ) (ss : List Label) : Bool :=
  (List.finRange 15).all fun e =>
    let q := t.route e
    q.good r && (edgeKey (r:=r) (field k) e == cell (labelSum ss q.blocks) (t.base e))

def Table.column (t : Table r d) (x : Code d) (e : Fin 15) :=
  xor (t.base e) (combine r x (t.route e).blocks)

private theorem vanish (b : Code r) (z : Quotient.Cube (r+4)) :
    pairing (vector (cell 0 b)) z = pairing (vector b) (tail z) := by
  have inj : Function.Injective (highIndex (r:=r)) := by
    intro i j h
    have he := congrArg Fin.val h
    simp only [highIndex] at he
    exact Fin.ext (by omega)
  let A := Finset.univ.image (highIndex (r:=r))
  change (∑ j, vector (cell 0 b) j * z j) = ∑ j, vector b j * z (highIndex j)
  rw [← Finset.sum_subset (Finset.subset_univ A)]
  · unfold A
    rw [Finset.sum_image inj.injOn]
    apply Finset.sum_congr rfl
    intro i _
    have code : (cell 0 b).val = 2^4 * b.val := by rw [cell_val]; simp
    simp only [Codes.vector, code, highIndex, Nat.testBit_two_pow_mul]
    simp
  · intro i _ hi
    have lt : i.val < 4 := by
      by_contra! ge
      exact hi (Finset.mem_image.mpr
        ⟨⟨i.val-4,by omega⟩,Finset.mem_univ _,Fin.ext (by simp [highIndex];omega)⟩)
    have code : (cell 0 b).val = 2^4 * b.val := by rw [cell_val]; simp
    simp only [Codes.vector, code, Nat.testBit_two_pow_mul, Nat.not_le_of_gt lt]
    simp

variable {S : Submodule Bit (Point → Bit)} {ss : List Label} {x : Code d} {t : Table r d}

theorem Table.read (ok : t.valid k ss = true)
    (model : Models (physicalSpace (r:=r) (k:=k) S) ss x.val)
    (e : Fin 15) (z : Quotient.Cube (r+4)) (h : packed r k z ∈ S) :
    packed r k z (numbered e) = pairing (vector (t.column x e)) (tail z) := by
  let a := edgeKey (r:=r) (field k) e
  let q := t.route e
  let b := cell (labelSum ss q.blocks) (combine r x q.blocks)
  have relation : a = cell (labelSum ss q.blocks) (t.base e) :=
    beq_iff_eq.mp (Bool.and_eq_true_iff.mp (List.all_eq_true.mp ok e (List.mem_finRange e))).2
  have sum : xor a b = cell 0 (t.column x e) := by
    rw [relation]
    unfold b
    rw [xor_cell, show xor (labelSum ss q.blocks) (labelSum ss q.blocks) = 0
      from Fin.ext (Nat.xor_self _)]
    rfl
  have hz : pairing (vector b) z = 0 :=
    (mem_orthogonal _ _).mp (computed_normal _ model q.blocks) z h
  have hv : pairing (vector a) z = packed r k z (numbered e) := by
    simpa only [Codes.vector_word] using edge_pair (r:=r) (field k) (field_read k) e (word z)
  rw [← vanish, ← sum, Codes.vector_xor,
    show pairing (vector a + vector b) z = pairing (vector a) z + pairing (vector b) z by
      simp [pairing, Quotient.dot, add_mul, Finset.sum_add_distrib], hz, add_zero,hv]

end Levine.LocalDoubleCut.Full
