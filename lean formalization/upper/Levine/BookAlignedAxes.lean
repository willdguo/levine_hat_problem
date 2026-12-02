import Levine.BookPrototypes
import Levine.FiniteProducts

/-! Matching the seven old edges determines the common book axis before
any choice of input word, output labels, or additional test hats. -/

namespace Levine.Books

open Anchor CutSpace GraphRelabel Terminal AnchorDegrees QuotientBridge
open scoped Classical

theorem degree_of_aligned {m : ℕ} (k l : Fin 10) (c d : Change)
    (a : Fin (OldProfile.coreScreen k).size ↪ Fin m)
    (b : Fin (OldProfile.coreScreen l).size ↪ Fin m)
    (aligned : CorePrices.aligned k l c d a b) :
    number (OldProfile.coreScreen k) (Triangle.oldSlot c) =
      number (OldProfile.coreScreen l) (Triangle.oldSlot d) := by
  let p := (Collision.point c).trans (Collision.point d).symm
  have same (v : Slot) : c.basis (numbered v).val=d.basis (numbered (p v)).val := by
    have eq : Collision.point d (p v)=Collision.point c v := (Collision.point d).apply_symm_apply _
    exact (congrArg Subtype.val eq).symm
  unfold number
  rw [←placement a,←placement b]
  apply transport p
  · intro v
    apply Bool.eq_iff_iff.mpr
    simp only [on,Bool.not_eq_true',Triangle.oldSlot_old,same v]
  · intro v hv
    have old := (Triangle.oldSlot_old c v).mp (by simpa only [on,Bool.not_eq_true'] using hv)
    have he := aligned v (p v) (same v) old
    cases h : c.swap (numbered v) != d.swap (numbered (p v)) <;>
      simp only [h,SevenProduct.swapEnds,Bool.false_eq_true,if_false,if_true,Prod.fst_swap,Prod.snd_swap] at he
    · exact Or.inl (Prod.ext he.1.symm he.2.symm)
    · exact Or.inr (Prod.ext he.2.symm he.1.symm)

private def axisFromDegree : ℕ → ℕ
  | 640 | 544 | 832 | 1120 | 1408 => 1
  | 637 | 343 => 2
  | _ => 3

set_option maxRecDepth 16384 in
set_option maxHeartbeats 1800000 in
private theorem book_degrees : ∀ (k : Kind) (s : Slot),
    axisFromDegree (number (OldProfile.coreScreen (core k)) s)=(axes s).normal.val := by
  decide +kernel

/-- The three normal directions suffice even in the abstract finite book
certificate, which quantifies over arbitrary placements with matching old edges. -/
theorem axis_of_aligned {m : ℕ} (k l : Kind) (c d : Change)
    (a : Fin (OldProfile.coreScreen (core k)).size ↪ Fin m)
    (b : Fin (OldProfile.coreScreen (core l)).size ↪ Fin m)
    (aligned : CorePrices.aligned (core k) (core l) c d a b) :
    (axes (Triangle.oldSlot c)).normal=(axes (Triangle.oldSlot d)).normal := by
  apply Fin.ext
  rw [←book_degrees k,←book_degrees l,degree_of_aligned _ _ c d a b aligned]

end Levine.Books
