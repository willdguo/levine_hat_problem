import Levine.ChartWalshSymmetry
import Levine.ChartWalshBasic

/-! A chart symmetry can act on many lifts of one image at once.
Each lift has a binary address. An affine address change is checked
on zero and the unit addresses, using the equations of the cuts. -/
namespace Levine.GraphCutSpan.Fixed.Symmetry

open Anchor Quotient GraphicMinor RankEight.Fourier
open GraphicMinor.Codes (Code vector word fromNat unit xor)
open LocalDoubleCut.Grid ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle
open ChartWalshPrice.Adaptive PhysicalCutMasks ChartWalsh
open private next from Levine.LocalDoubleGrid
open private ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Sparse.Basic.read from Levine.ChartWalshBasic
open private intersection_read from Levine.ChartWalshMasks
open private zeroSet from Levine.ChartWalshPivotMinor
open private shift shift_bit flip flip_bit map_all from Levine.ChartWalshSymmetry

variable {r k d : ℕ}

private theorem advance (x : Code d) (m : Move d) :
    vector (next x m) = vector x + (vector x m.1) • coordinate m.2 := by
  cases h : x.val.testBit m.1.val
  · rw [next,if_neg (by simp [h]),show vector x m.1 = 0 by simp [Codes.vector,h],
      zero_smul,add_zero]
  · rw [next,if_pos h,Codes.vector_xor,Codes.vector_unit,
      show vector x m.1 = 1 by simp [Codes.vector,h],one_smul]

private theorem transpose (ms : List (Move d))
    (ok : ms.all (fun m => decide (m.1 ≠ m.2)) = true) (x y : Code d) :
    pairing (vector (perm ms x)) (vector (perm (ms.map Prod.swap) y)) =
      pairing (vector x) (vector y) := by
  induction ms generalizing x y with
  | nil => rfl
  | cons m ms ih =>
    obtain ⟨first,rest⟩ := Bool.and_eq_true_iff.mp ok
    have ne := of_decide_eq_true first
    rw [List.map_cons]
    change pairing (vector (perm ms (next x m))) (vector (perm _ (next y m.swap))) = _
    rw [ih rest,advance,advance]
    have symm (x y : Cube d) : pairing x y = pairing y x := by simp [pairing,dot,mul_comm]
    have twice : ∀ a : Bit, a+a=0 := by decide
    rw [map_add,map_smul,pairing_coordinate,symm,map_add,map_smul,pairing_coordinate,
      symm (vector y)]
    simp only [Prod.fst_swap,Prod.snd_swap,Pi.add_apply,Pi.smul_apply,
      show (coordinate m.2) m.1 = 0 by simp [coordinate,ne],
      mul_zero,add_zero,smul_eq_mul]
    rw [add_assoc,mul_comm (vector x m.1),twice,add_zero]

structure Lift (r d : ℕ) where
  action : Action r
  moves : List (Move d)
  toggles : List (Fin d)

private def toggle (js : List (Fin d)) (x : Code d) :=
  js.foldl (fun y j => xor y (unit j)) x

private theorem toggle_affine (js : List (Fin d)) (x y : Code d) :
    toggle js (xor x y) = xor (toggle js x) y := by
  induction js generalizing x with
  | nil => rfl
  | cons j js ih =>
    change toggle js (xor (xor x y) (unit j)) = xor (toggle js (xor x (unit j))) y
    rw [show xor (xor x y) (unit j) = xor (xor x (unit j)) y from
      Fin.ext (by simp [Codes.xor,Nat.xor_assoc,Nat.xor_comm y.val]),ih]

def Lift.map (a : Lift r d) (x : Code d) := toggle a.toggles (perm a.moves x)

private def Affine (f : Code d → Code r) :=
  ∀ x y z, f (xor (xor x y) z) = xor (xor (f x) (f y)) (f z)

private theorem toggle_aff (js : List (Fin d)) : Affine (toggle js) := by
  intro x y z
  rw [toggle_affine,toggle_affine]
  have e : xor (toggle js y) (toggle js z) = xor y z := by
    have h := toggle_affine js y (xor y z)
    rw [show xor y (xor y z) = z from Fin.ext (by simp [Codes.xor,←Nat.xor_assoc])] at h
    rw [h]
    apply Fin.ext
    simp [Codes.xor,←Nat.xor_assoc]
  rw [show ∀ a b c : Code d, xor (xor a b) c = xor a (xor b c) from
    fun _ _ _ => Fin.ext (Nat.xor_assoc _ _ _)]
  rw [show ∀ a b c : Code d, xor (xor a b) c = xor a (xor b c) from
    fun _ _ _ => Fin.ext (Nat.xor_assoc _ _ _),e]

private def sample (f : Code d → Code r) :=
  f (fromNat d 0) :: (List.finRange d).map fun j => f (unit j)

private theorem same_of_sample (f g : Code d → Code r) (hf : Affine f) (hg : Affine g)
    (same : sample f = sample g) : f = g := by
  let z := fromNat d 0
  obtain ⟨zero,eq⟩ := List.cons.inj same
  have unitEq (i : Fin d) : f (unit i) = g (unit i) :=
    List.map_inj_left.mp eq i (List.mem_finRange i)
  have linear (h : Code d → Code r) (aff : Affine h) (x y : Code d) :
      xor (h (xor x y)) (h z) = xor (xor (h x) (h z)) (xor (h y) (h z)) := by
    have a := aff x y z
    rw [show xor (xor x y) z = xor x y from Fin.ext (by simp [Codes.xor,z,fromNat])] at a
    rw [a]
    apply Fin.ext
    simp [Codes.xor,Nat.xor_assoc]
    rw [Nat.xor_comm (h y).val (h z).val,←Nat.xor_assoc,Nat.xor_self,Nat.zero_xor]
  funext x
  have step := equal_of_unit (fun y => xor (f y) (f z)) (fun y => xor (g y) (g z))
    (linear f hf) (linear g hg) (fun i => congrArg₂ Codes.xor (unitEq i) zero) x
  have h := congrArg Fin.val step
  apply Fin.ext
  change (f x).val ^^^ (f z).val = (g x).val ^^^ (g z).val at h
  rw [show f z = g z from zero] at h
  simpa [Nat.xor_assoc] using congrArg (fun x => x ^^^ (g z).val) h

private def normal (r : ℕ) (sc : Scheme d) (q : Route d) (x : Code d) :=
  cell (labelSum sc.basis q.blocks) (combine r x q.blocks)

private theorem normal_aff (r : ℕ) (sc : Scheme d) (q : Route d) : Affine (normal r sc q) := by
  intro x y z
  unfold normal
  rw [combine_xor,combine_xor,xor_cell,xor_cell]
  have h (v : Label) : xor (xor v v) v = v := Fin.ext (by simp [Codes.xor])
  rw [h]

private def Lift.source (a : Lift r d) (sc : Scheme d) (q : Route d) (x : Code d) :=
  perm (a.action.moves.map Prod.swap) (normal r sc q x)

private def Lift.target (a : Lift r d) (sc : Scheme d) (q : Route d) (x : Code d) :=
  normal r sc q (a.map x)

private theorem Lift.source_aff (a : Lift r d) (sc : Scheme d) (q : Route d) :
    Affine (a.source sc q) := by
  intro x y z
  unfold Lift.source
  rw [normal_aff r sc q x y z,perm_xor,perm_xor]

private theorem Lift.target_aff (a : Lift r d) (sc : Scheme d) (q : Route d) :
    Affine (a.target sc q) := by
  intro x y z
  unfold Lift.target Lift.map
  rw [perm_xor,perm_xor,toggle_aff a.toggles,normal_aff]

def Lift.valid (k : ℕ) (sc : Scheme d) (a : Lift r d) :=
  a.action.valid k &&
  let src := sc.routes.map fun q => sample (a.source sc q)
  let dst := sc.routes.map fun q => sample (a.target sc q)
  src.all dst.contains && dst.all src.contains

private theorem Lift.matching {a : Lift r d} {sc : Scheme d}
    (ok : a.valid k sc = true) (x : Code d) (v : Cells r) :
    v ∈ (equations r sc x).map (perm (a.action.moves.map Prod.swap)) ↔
      v ∈ equations r sc (a.map x) := by
  obtain ⟨forward,backward⟩ := Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp ok).2
  change v ∈ (sc.routes.map fun q => normal r sc q x).map _ ↔
    v ∈ sc.routes.map fun q => a.target sc q x
  rw [List.map_map,List.mem_map,List.mem_map]
  constructor
  · rintro ⟨u,hu,rfl⟩
    obtain ⟨q,hq,e⟩ := List.mem_map.mp (List.contains_iff_mem.mp
      (List.all_eq_true.mp forward _ (List.mem_map.mpr ⟨u,hu,rfl⟩)))
    exact ⟨q,hq,congrFun (same_of_sample _ _ (a.target_aff sc q) (a.source_aff sc u) e) x⟩
  · rintro ⟨u,hu,rfl⟩
    obtain ⟨q,hq,e⟩ := List.mem_map.mp (List.contains_iff_mem.mp
      (List.all_eq_true.mp backward _ (List.mem_map.mpr ⟨u,hu,rfl⟩)))
    exact ⟨q,hq,congrFun (same_of_sample _ _ (a.source_aff sc q) (a.target_aff sc u) e) x⟩

theorem Lift.transfer {a : Lift r d} {sc : Scheme d}
    (patterns : Patterns r) (ok : a.valid k sc = true) (x : Code d)
    (h : Pivot.Spaces.Safe r k (gate (maskAt r sc (a.map x)))) :
    Pivot.Spaces.Safe r k (gate (maskAt r sc x)) := by
  have act := (Bool.and_eq_true_iff.mp ok).1
  intro n
  refine relabel_of (map_all a.action act) ?_ h
  intro y
  rw [Bool.eq_iff_iff,maskAt,maskAt,intersection_read _ _ y,
    intersection_read _ _ (perm a.action.moves y)]
  have ne := (Bool.and_eq_true_iff.mp act).1
  simp only [← Lift.matching ok x,List.forall_mem_map,
    ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Sparse.Basic.read patterns,transpose _ ne]

end Levine.GraphCutSpan.Fixed.Symmetry
