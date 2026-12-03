import Levine.RankSevenMass
import Levine.RankSevenPacked
import Levine.RankEightPhysical

/-! Six formal changes of coordinates put the marked tetrahedral
restriction of sixteen rank-seven quotient representatives in the same
six positions. The parity calculation applies to every word in the
physical cut space, with arbitrary physical hat labels. -/

namespace Levine.RankSeven.TetrahedralRows

open Anchor Quotient CutSpace QuotientBridge QuotientSymmetry FiniteGame RankEightIdentification SpaceCensus Finset
open scoped BigOperators
set_option maxRecDepth 65536
set_option maxHeartbeats 24000000

def row : Fin 16→Fin 37 := ![5,10,12,14,17,18,25,36,20,22,23,24,26,28,32,33]
def group : Fin 16→Fin 6 := ![0,0,0,0,0,0,0,0,1,2,3,4,3,5,3,5]

private def forward : Fin 6→Fin 16→ℕ := ![![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],![0,4,6,2,1,5,7,3,9,13,15,11,8,12,14,10],![0,4,10,14,1,5,11,15,13,9,7,3,12,8,6,2],![0,4,2,6,1,5,3,7,13,9,15,11,12,8,14,10],![0,10,2,8,15,5,13,7,3,9,1,11,12,6,14,4],![0,8,2,10,13,5,15,7,1,9,3,11,12,4,14,6]]
private def backward : Fin 6→Fin 16→ℕ := ![![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],![0,4,3,7,1,5,2,6,12,8,15,11,13,9,14,10],![0,4,15,11,1,5,14,10,13,9,2,6,12,8,3,7],![0,4,2,6,1,5,3,7,13,9,15,11,12,8,14,10],![0,10,2,8,15,5,13,7,3,9,1,11,12,6,14,4],![0,8,2,10,13,5,15,7,1,9,3,11,12,4,14,6]]

private def applyMap (g : Fin 6) (u : Four) := pointOfNat (forward g (Ambient.fourCode u))
private def undo (g : Fin 6) (u : Four) := pointOfNat (backward g (Ambient.fourCode u))
private theorem left : ∀ g u,undo g (applyMap g u)=u := by decide
private theorem right : ∀ g u,applyMap g (undo g u)=u := by decide
private theorem add : ∀ g (u v : Four),applyMap g (u+v)=applyMap g u+applyMap g v := by decide +kernel
private theorem mul : ∀ g (t : Bit) (u : Four),applyMap g (t•u)=t•applyMap g u := by decide

def change (g : Fin 6) : Four ≃ₗ[Bit] Four where
  toFun := applyMap g
  invFun := undo g
  left_inv := left g
  right_inv := right g
  map_add' := add g
  map_smul' := mul g

private def checkTail (q : Q) := (q 7==q 8) && (q 8==q 9) && (q 9==q 10)

private theorem generators : ∀ a : Fin 16,(Archive.basis 7 (row a).val).all
    (fun w=>checkTail (action (change (group a)) (vector w)))=true := by decide +kernel

theorem contained (a : Fin 16) (q : Q) (hq : q∈decode (Archive.basis 7 (row a).val)) :
    action (change (group a)) q∈decode (Archive.basis 8 0) := by
  have le : decode (Archive.basis 7 (row a).val)≤(decode (Archive.basis 8 0)).comap (action (change (group a))) := by
    apply decode_le
    intro w hw
    apply (quotient_iff _).mpr
    have h := List.all_eq_true.mp (generators a) w hw
    simpa only [checkTail,Tail,Bool.and_eq_true,beq_iff_eq,and_assoc] using h
  exact le hq

theorem core {n : ℕ} (i j : Point→Fin n) (distinct : ∀ v,i v≠j v) (a : Fin 16)
    (image : LinearMap.range (projected i j)=decode (Archive.basis 7 (row a).val)) :
    let L := points (change (group a))
    RankEight.Packing.Placed .tetrahedron (i ∘ L) (j ∘ L) ∨ RankEight.Packing.Placed .doubled (i ∘ L) (j ∘ L) := by
  let L := points (change (group a))
  apply Levine.Tetrahedron.physical_shapes _ (fun q=>distinct (L (slot q)))
  intro x
  let y := (Levine.physicalWord n).symm x
  have h : coordinates (cutMap i j y)∈decode (Archive.basis 7 (row a).val) := image ▸ LinearMap.mem_range_self _ y
  have h' : coordinates (cutMap (i ∘ L) (j ∘ L) y)∈decode (Archive.basis 8 0) := by
    change projected (i ∘ L) (j ∘ L) y∈_
    rw [projected_relabel]
    exact contained a _ h
  have even := (preimage_iff _).mp h'
  simpa only [bits_cutMap,y,Equiv.apply_symm_apply,active] using even

end Levine.RankSeven.TetrahedralRows
