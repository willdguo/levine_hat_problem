import Levine.LocalDoubleFullMasks

/-! A three-dimensional image leaves one additional column coordinate.
The low coordinates are affine in the lift and the final coordinate is
fixed by the image. This description works for any quotient rank. -/
namespace Levine.LocalDoubleCut.OneExtra

open Anchor CutSpace QuotientBridge PhysicalCutMasks RankSeven.Ambient RankEight.Fourier
open GraphicMinor Grid SpaceCensus
open GraphicMinor.Codes (Code xor vector word)
open private edge_pair from Levine.PhysicalCutEdgeColumns
open private cell_val from Levine.LocalDoubleGrid
open private vanish from Levine.LocalDoubleFullColumns
open private component component_bit full bit_full toggle toggle_bit from Levine.LocalDoubleFullMasks

set_option maxHeartbeats 1100000

abbrev Matrix (h : ℕ) := Fin 15 → Fin h → ℕ

variable {r : ℕ}

structure Table (r d : ℕ) where
  extra : Label
  base : Fin 15 → Code r
  upper : Fin 15 → Bool
  blocks : Fin 15 → List ℕ

variable {d k n : ℕ} {ss : List Label} {x : Code d} {t : Table r d}
    {i j : Point → Fin n}

def Table.valid (t : Table r d) (k : ℕ) (ss : List Label) :=
  (List.finRange 15).all fun e =>
    let ell := xor (labelSum ss (t.blocks e)) (if t.upper e then t.extra else 0)
    edgeKey (r:=r) (field k) e == cell ell (t.base e)

def Table.low (t : Table r d) (x : Code d) (e : Fin 15) :=
  xor (t.base e) (combine r x (t.blocks e))

def bit (b : Bool) : Bit := if b then 1 else 0

def Table.column (t : Table r d) (x : Code d) (e : Fin 15) : Quotient.Cube (r+1) :=
  Fin.snoc (vector (t.low x e)) (bit (t.upper e))

private theorem cancel (a b : Label) : xor (xor a b) a = b := by
  apply Fin.ext
  change (a.val ^^^ b.val) ^^^ a.val = b.val
  rw [Nat.xor_comm a.val, Nat.xor_assoc,Nat.xor_self,Nat.xor_zero]

private theorem residual (s : Label) (a : Code r) :
    vector (cell s a) = vector (cell 0 a) + vector (cell s 0) := by
  rw [← Codes.vector_xor,xor_cell]
  have h : xor (0 : Label) s = s := Fin.ext (Nat.zero_xor _)
  have g : xor a 0 = a := Fin.ext (Nat.xor_zero _)
  rw [h,g]

private def params (t : Table r d) (z : Quotient.Cube (r+4)) : Quotient.Cube (r+1) :=
  Fin.snoc (tail z) (pairing (vector (cell t.extra (0 : Code r))) z)

private theorem column_read (ok : t.valid k ss = true)
    (model : Models (physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (e : Fin 15) (z : Quotient.Cube (r+4)) (member : packed r k z ∈ LinearMap.range (cutMap i j)) :
    packed r k z (numbered e) = pairing (t.column x e) (params t z) := by
  let a := edgeKey (r:=r) (field k) e
  let b := cell (labelSum ss (t.blocks e)) (combine r x (t.blocks e))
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
  have hv : pairing (vector a) z = packed r k z (numbered e) := by
    simpa only [Codes.vector_word] using edge_pair (r:=r) (field k) (field_read k) e (word z)
  have add (u v : Quotient.Cube (r+4)) : pairing (u+v) z = pairing u z + pairing v z := by
    simp [pairing,Quotient.dot,add_mul,Finset.sum_add_distrib]
  have h : pairing (vector (cell s (t.low x e))) z = packed r k z (numbered e) := by
    rw [←sum,Codes.vector_xor,add,hz,add_zero,hv]
  rw [←h,residual,add,vanish]
  change _ = ∑ u, t.column x e u * params t z u
  rw [Fin.sum_univ_castSucc]
  simp only [Table.column,params,Fin.snoc_castSucc,Fin.snoc_last]
  cases he : t.upper e
  · have zero : vector (cell 0 (0 : Code r)) = 0 := by
      have eq : cell 0 (0 : Code r) = 0 := by apply Fin.ext; rw [cell_val]; simp
      rw [eq]
      funext j
      simp [Codes.vector]
    simp [s,he,zero,bit,pairing,Quotient.dot]
  · simp [s,he,bit,pairing,Quotient.dot]

theorem Table.fits (ok : t.valid k ss = true)
    (model : Models (physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k)) :
    ∀ X, ∃ y, ∀ e, cutMap i j X (numbered e) = pairing (t.column x e) y := by
  intro X
  have mem : coordinates (cutMap i j X) ∈ decode (Archive.basis r k) := by
    rw [←chart]
    exact LinearMap.mem_range_self (projected i j) X
  obtain ⟨z,he⟩ := (packed_range _).mpr mem
  exact ⟨params t z, fun e => (congrFun he.symm (numbered e)).trans
    (column_read ok model e z (he.symm ▸ LinearMap.mem_range_self _ _))⟩

def Table.planes (t : Table r d) : Matrix (r+1) :=
  fun e => Fin.snoc
    (fun j : Fin r => toggle d (component r d j.val (t.blocks e)) ((t.base e).val.testBit j.val))
    (if t.upper e then full d else 0)

def read {h : ℕ} (v : Matrix h) (x : ℕ) (e : Fin 15) : Quotient.Cube h :=
  fun j => bit ((v e j).testBit x)

theorem read_planes (t : Table r d) (x : Code d) :
    read t.planes x.val = t.column x := by
  funext e j
  refine Fin.lastCases ?_ (fun a => ?_) j
  · simp only [read,Table.planes,Table.column,Fin.snoc_last]
    cases t.upper e <;> simp [bit,bit_full x]
  · simp only [read,Table.planes,Table.column,Fin.snoc_castSucc,toggle_bit,component_bit]
    simp only [bit,Table.low,Codes.vector,Codes.xor,Nat.testBit_xor,Bool.xor_comm]

end Levine.LocalDoubleCut.OneExtra
