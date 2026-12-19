import Levine.LocalDoubleFiveLabels
import Levine.LocalDoubleFullMasks

/-! A three-dimensional image in a rank-four chart leaves one extra
bit. For each edge label, subtract its representative in the image.
The remainder is either zero or a single fixed label. Thus the low
four column bits are affine in the address and the fifth bit is fixed. -/
namespace Levine.LocalDoubleCut.Five

open Anchor CutSpace QuotientBridge PhysicalCutMasks RankSeven.Ambient RankEight.Fourier
open GraphicMinor Grid SpaceCensus
open GraphicMinor.Codes (Code xor vector word)
open private edge_pair from Levine.PhysicalCutEdgeColumns
open private vanish from Levine.LocalDoubleFullColumns
open private component component_bit full bit_full toggle toggle_bit from Levine.LocalDoubleFullMasks

set_option maxHeartbeats 1100000

abbrev Pivot := Fin 15 × Fin 5
abbrev Matrix := Fin 15 → Fin 5 → ℕ

structure Table (d : ℕ) where
  extra : Label
  base : Fin 15 → Code 4
  upper : Fin 15 → Bool
  blocks : Fin 15 → List ℕ
  pivots : List Pivot

variable {d k n : ℕ} {ss : List Label} {x : Code d} {t : Table d}
    {i j : Point → Fin n}

def Table.valid (t : Table d) (k : ℕ) (ss : List Label) :=
  (List.finRange 15).all fun e =>
    let ell := xor (labelSum ss (t.blocks e)) (if t.upper e then t.extra else 0)
    edgeKey (r:=4) (field k) e == cell ell (t.base e)

def Table.low (t : Table d) (x : Code d) (e : Fin 15) :=
  xor (t.base e) (combine 4 x (t.blocks e))

private def bit (b : Bool) : Bit := if b then 1 else 0

def Table.column (t : Table d) (x : Code d) (e : Fin 15) : Quotient.Cube 5 :=
  Fin.snoc (vector (t.low x e)) (bit (t.upper e))

private theorem cancel (a b : Label) : xor (xor a b) a = b := by
  apply Fin.ext
  change (a.val ^^^ b.val) ^^^ a.val = b.val
  rw [Nat.xor_comm a.val, Nat.xor_assoc,Nat.xor_self,Nat.xor_zero]

private theorem residual (s : Label) (a : Code 4) :
    vector (cell s a) = vector (cell 0 a) + vector (cell s 0) := by
  rw [← Codes.vector_xor,xor_cell]
  have h : xor (0 : Label) s = s := Fin.ext (Nat.zero_xor _)
  have g : xor a 0 = a := Fin.ext (Nat.xor_zero _)
  rw [h,g]

private def params (t : Table d) (z : Quotient.Cube (4+4)) : Quotient.Cube 5 :=
  Fin.snoc (tail z) (pairing (vector (cell t.extra (0 : Code 4))) z)

private theorem column_read (ok : t.valid k ss = true)
    (model : Models (physicalSpace (r:=4) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (e : Fin 15) (z : Quotient.Cube (4+4)) (member : packed 4 k z ∈ LinearMap.range (cutMap i j)) :
    packed 4 k z (numbered e) = pairing (t.column x e) (params t z) := by
  let a := edgeKey (r:=4) (field k) e
  let b := cell (labelSum ss (t.blocks e)) (combine 4 x (t.blocks e))
  let s := if t.upper e then t.extra else (0 : Label)
  have relation : a = cell (xor (labelSum ss (t.blocks e)) s) (t.base e) :=
    beq_iff_eq.mp (List.all_eq_true.mp ok e (List.mem_finRange e))
  have sum : xor a b = cell s (t.low x e) := by
    rw [relation]
    unfold b
    rw [xor_cell,cancel]
    rfl
  have hz : pairing (vector b) z = 0 :=
    (mem_orthogonal _ _).mp (computed_normal _ model (t.blocks e)) z member
  have hv : pairing (vector a) z = packed 4 k z (numbered e) := by
    simpa only [Codes.vector_word] using edge_pair (r:=4) (field k) (field_read k) e (word z)
  have add (u v : Quotient.Cube (4+4)) : pairing (u+v) z = pairing u z + pairing v z := by
    simp [pairing,Quotient.dot,add_mul,Finset.sum_add_distrib]
  have h : pairing (vector (cell s (t.low x e))) z = packed 4 k z (numbered e) := by
    rw [←sum,Codes.vector_xor,add,hz,add_zero,hv]
  rw [←h,residual,add,vanish]
  change _ = ∑ u, t.column x e u * params t z u
  rw [Fin.sum_univ_castSucc]
  simp only [Table.column,params,Fin.snoc_castSucc,Fin.snoc_last]
  cases he : t.upper e
  · have zero : vector (cell 0 (0 : Code 4)) = 0 := by decide
    simp [s,he,zero,bit,pairing,Quotient.dot]
  · simp [s,he,bit,pairing,Quotient.dot]

theorem Table.fits (ok : t.valid k ss = true)
    (model : Models (physicalSpace (r:=4) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 4 k)) :
    ∀ X, ∃ y, ∀ e, cutMap i j X (numbered e) = pairing (t.column x e) y := by
  intro X
  have mem : coordinates (cutMap i j X) ∈ decode (Archive.basis 4 k) := by
    rw [←chart]
    exact LinearMap.mem_range_self (projected i j) X
  obtain ⟨z,he⟩ := (packed_range _).mpr mem
  exact ⟨params t z, fun e => (congrFun he.symm (numbered e)).trans
    (column_read ok model e z (he.symm ▸ LinearMap.mem_range_self _ _))⟩

def Table.planes (t : Table d) : Matrix :=
  fun e => Fin.snoc
    (fun j : Fin 4 => toggle d (component 4 d j.val (t.blocks e)) ((t.base e).val.testBit j.val))
    (if t.upper e then full d else 0)

def read (v : Matrix) (x : ℕ) (e : Fin 15) : Quotient.Cube 5 :=
  fun j => bit ((v e j).testBit x)

theorem read_planes (t : Table d) (x : Code d) :
    read t.planes x.val = t.column x := by
  funext e j
  refine Fin.lastCases ?_ (fun a => ?_) j
  · simp only [read,Table.planes,Table.column,Fin.snoc_last]
    cases t.upper e <;> simp [bit,bit_full x]
  · simp only [read,Table.planes,Table.column,Fin.snoc_castSucc,toggle_bit,component_bit]
    simp only [bit,Table.low,Codes.vector,Codes.xor,Nat.testBit_xor,Bool.xor_comm]

end Levine.LocalDoubleCut.Five
