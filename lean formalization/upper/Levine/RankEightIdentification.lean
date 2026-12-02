import Levine.Quotient.Archive.Bases
import Levine.Quotient.CensusCosts
import Levine.Tetrahedron
import Levine.QuotientCoding

/-! The unique eight-dimensional quotient row has seven free coordinates
and four equal coordinates. In physical positions this is exactly even
parity on the four triangles of the marked six-edge core. -/

namespace Levine.RankEightIdentification

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus
open scoped BigOperators

set_option maxRecDepth 8192
set_option maxHeartbeats 0
set_option exponentiation.threshold 4096

theorem roster : Archive.count 8 = 1 ∧ (Archive.basis 8 0).map Fin.val = [1,2,4,8,16,32,64,1920] := by decide

def Tail (q : Quotient.Q) := q 7=q 8 ∧ q 8=q 9 ∧ q 9=q 10

private def valid (w : Code) : Bool := ((Packed.members (Archive.basis 8 0)).testBit w.val) ==
  ((w.val.testBit 7 == w.val.testBit 8) && (w.val.testBit 8 == w.val.testBit 9) && (w.val.testBit 9 == w.val.testBit 10))

private theorem all_valid : ∀ i : Fin 32, (List.range 64).all
    (fun j => valid ⟨(64*i.val+j)%2048,Nat.mod_lt _ (by decide)⟩)=true := by decide +kernel

theorem quotient_iff (q : Quotient.Q) : q∈decode (Archive.basis 8 0) ↔ Tail q := by
  let w := encoded q
  have hi : w.val/64<32 := by omega
  have h := List.all_eq_true.mp (all_valid ⟨w.val/64,hi⟩) (w.val%64) (List.mem_range.mpr (Nat.mod_lt _ (by decide)))
  have ei : (⟨(64*(w.val/64)+w.val%64)%2048,Nat.mod_lt _ (by decide)⟩ : Code)=w :=
    Fin.ext (by change (64*(w.val/64)+w.val%64)%2048=w.val; omega)
  change valid ⟨(64*(w.val/64)+w.val%64)%2048,_⟩=true at h
  rw [ei] at h
  have bv := beq_iff_eq.mp h
  have iff : ∀ a b c d : Bool,
    (a==b && b==c && c==d)=true ↔
      ((if a then (1 : Bit) else 0)=(if b then 1 else 0)) ∧
      ((if b then (1 : Bit) else 0)=(if c then 1 else 0)) ∧
      ((if c then (1 : Bit) else 0)=(if d then 1 else 0)) := by decide
  rw [← vector_encoded q,decode_mem,← Packed.members_bit]
  change (Packed.members _).testBit w.val=true ↔ Tail (vector w)
  rw [bv]
  exact iff _ _ _ _

/-- In the order 01, 02, 03, 12, 13, 23, the physical positions
are labelled 1, 12, 14, 13, 15, 2. -/
def slot (j : Fin 6) : Point := numbered (![0,11,13,12,14,1] j)

def core (x : Point → Bit) (j : Fin 6) := x (slot j)

private def Even (x : Fin 6 → Bit) : Prop :=
  x 0+x 1+x 3=0 ∧ x 0+x 2+x 4=0 ∧ x 1+x 2+x 5=0 ∧ x 3+x 4+x 5=0

private theorem cast_even : ∀ v : Fin 6 → Bit, Even v ↔ Tetrahedron.evenTriangles (fun j => decide (v j≠0)) := by
  unfold Even Tetrahedron.evenTriangles
  decide

private theorem add_even : ∀ u v : Fin 6 → Bit, Even v → (Even (u+v) ↔ Even u) := by
  intro u v hv
  obtain ⟨a,b,c,d⟩ := hv
  have sum (i j k : Fin 6) : (u+v) i+(u+v) j+(u+v) k = (u i+u j+u k)+(v i+v j+v k) := by
    simp only [Pi.add_apply]; abel
  simp only [Even,sum,a,b,c,d,add_zero]

private theorem character_even : ∀ t : Four, Even (fun j => dot t (slot j).val) := by unfold Even; decide

private theorem section_even (q : Quotient.Q) : Even (core (zeroSection q)) ↔ Tail q := by
  change (0+q 7+q 8=0 ∧ 0+q 9+q 10=0 ∧ q 7+q 9+0=0 ∧ q 8+q 10+0=0) ↔ _
  exact (by decide : ∀ a b c d : Bit, (0+a+b=0 ∧ 0+c+d=0 ∧ a+c+0=0 ∧ b+d+0=0) ↔ a=b ∧ b=c ∧ c=d) _ _ _ _

theorem preimage_iff (x : Point → Bit) : coordinates x∈decode (Archive.basis 8 0) ↔
    Tetrahedron.evenTriangles (fun j => bits x (slot j)) := by
  have eq : core (zeroSection (coordinates x)) = core x + fun j => dot (axisValues x) (slot j).val :=
    funext fun j => zeroSection_coordinates x (slot j)
  rw [quotient_iff,← section_even,eq,add_even _ _ (character_even _)]
  exact cast_even _

/-- Every physical realization of the archived rank-eight quotient has
a tetrahedron or a doubled triangle on the six indicated edges. -/
theorem physical_shapes {n : ℕ} (i j : Point → Fin n) (hd : ∀ v, i v ≠ j v)
    (image : LinearMap.range (projected i j) = decode (Archive.basis 8 0)) :
    let edges := fun k => (i (slot k),j (slot k))
    Tetrahedron.Placed Tetrahedron.simplex edges ∨ Tetrahedron.Placed Tetrahedron.doubled edges := by
  apply Tetrahedron.physical_shapes _ (fun k => hd (slot k))
  intro x
  let y := (physicalWord n).symm x
  have h : coordinates (cutMap i j y) ∈ decode (Archive.basis 8 0) := image ▸ LinearMap.mem_range_self (projected i j) y
  have ok := (preimage_iff _).mp h
  simpa only [bits_cutMap, y, Equiv.apply_symm_apply,active] using ok

end Levine.RankEightIdentification
