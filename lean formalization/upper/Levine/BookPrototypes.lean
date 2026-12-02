import Levine.BookAxes
import Levine.Classification

/-! The paired search starts from six fixed labeled prototypes. Each
agrees with the corresponding physical book after an invertible change
on its seven pairs and a permutation of the vertex labels. Two books
on the same physical anchor necessarily use the same one of three axes. -/

namespace Levine.Books

open Anchor FiniteGame Terminal
open scoped Classical

def prototype : Kind → Fin 7 → Fin 10 × Fin 10 := ![
  ![(2,2),(3,3),(2,2),(5,5),(6,6),(7,7),(8,8)],
  ![(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8)],
  ![(2,2),(3,3),(2,3),(5,5),(6,6),(7,7),(8,8)],
  ![(2,2),(3,3),(2,4),(5,5),(6,6),(7,7),(8,8)],
  ![(2,2),(3,3),(4,2),(5,5),(6,6),(7,7),(8,8)],
  ![(2,2),(3,3),(4,9),(5,5),(6,6),(7,7),(8,8)]]

def vertices : Kind → Fin 10 → Fin 10 := ![
  ![0,1,2,5,8,3,4,7,6,9], id, ![0,1,2,3,8,4,5,6,7,9], id, id, ![0,1,2,3,5,6,7,8,9,4]]

def frame (k : Kind) : Axis := if k=0 then ⟨0,1,5,2⟩ else ⟨0,1,2,4⟩

def pairIndex (k : Kind) (t : Fin 7) : Fin 7 :=
  Fin.ofNat 7 (((frame k).rotate ⟨t.val+1,by omega⟩).val-1)

set_option maxRecDepth 8192
set_option maxHeartbeats 1600000

theorem physical_prototypes : ∀ k : Kind,
    Function.Bijective (vertices k) ∧ Function.Bijective (pairIndex k) ∧
    vertices k 0=0 ∧ vertices k 1=1 ∧
    (∀ u v : Fin 8, (frame k).rotate (Fin.ofNat 8 (u.val ^^^ v.val)) =
      Fin.ofNat 8 (((frame k).rotate u).val ^^^ ((frame k).rotate v).val)) ∧
    ∀ t, leaves k (pairIndex k t) = ((vertices k (prototype k t).1).val,
      (vertices k (prototype k t).2).val) ∧ pairWeight k (pairIndex k t)=pairWeight k t := by
  decide +kernel

private def axisOfValue : ℕ → ℕ
  | 640 | 544 | 832 | 1120 | 1408 => 1
  | 637 | 343 => 2
  | _ => 3

private theorem by_degree : ∀ (k : Kind) (n : Slot),
    axisOfValue (CoreGeometry.values (core k) n)=(axes n).normal.val := by decide +kernel

theorem common_axis {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y z : Observations n) (c d : GraphRelabel.Change) (k l : Kind)
    (left : Classification.AtCore hn g T y c (core k))
    (right : Classification.AtCore hn g T z d (core l)) :
    (axes (Triangle.oldSlot c)).normal = (axes (Triangle.oldSlot d)).normal := by
  apply Fin.ext
  rw [←by_degree k,←by_degree l]
  exact congrArg axisOfValue (CoreGeometry.same_anchor hn g T y z c d (core k) (core l) left right)

end Levine.Books
