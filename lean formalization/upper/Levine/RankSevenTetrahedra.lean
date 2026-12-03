import Levine.RankSevenMass
import Levine.RankEightPhysical

/-! Eight of the rank-seven quotient rows are subspaces of the marked
rank-eight representative. Its parity proof already forces a tetrahedron
or doubled triangle on those six edges in every physical realization. -/

namespace Levine.RankSeven.Tetrahedra

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus RankEightIdentification Finset
open scoped BigOperators Classical

def indices : List (Fin 37) := [5,10,12,14,17,18,25,36]

private theorem generators : ∀ k∈indices,∀ w∈Archive.basis 7 k.val,
    RankEightIdentification.Tail (vector w) := by
  have ok : indices.all (fun k=>(Archive.basis 7 k.val).all
    (fun w=>((w.val.testBit 7==w.val.testBit 8) && (w.val.testBit 8==w.val.testBit 9) &&
      (w.val.testBit 9==w.val.testBit 10))))=true := by decide
  intro k hk w hw
  have bits := List.all_eq_true.mp (List.all_eq_true.mp ok k hk) w hw
  change _=true at bits
  simp only [Bool.and_eq_true,beq_iff_eq] at bits
  let value (a : Bool) : Bit := if a then 1 else 0
  exact ⟨congrArg value bits.1.1,congrArg value bits.1.2,congrArg value bits.2⟩

theorem contained (k : Fin 37) (hk : k∈indices) :
    decode (Archive.basis 7 k.val)≤decode (Archive.basis 8 0) :=
  decode_le _ (fun w hw=>(quotient_iff _).mpr (generators k hk w hw))

theorem core {n : ℕ} (i j : Point→Fin n) (distinct : ∀ v,i v≠j v) (k : Fin 37)
    (hk : k∈indices) (image : LinearMap.range (projected i j)=decode (Archive.basis 7 k.val)) :
    RankEight.Packing.Placed .tetrahedron i j ∨ RankEight.Packing.Placed .doubled i j := by
  apply Levine.Tetrahedron.physical_shapes _ (fun q=>distinct (slot q))
  intro x
  let y := (Levine.physicalWord n).symm x
  have h : coordinates (cutMap i j y)∈decode (Archive.basis 7 k.val) := image ▸ LinearMap.mem_range_self _ y
  have even := (preimage_iff _).mp (contained k hk h)
  simpa only [bits_cutMap,y,Equiv.apply_symm_apply,active] using even

end Levine.RankSeven.Tetrahedra
