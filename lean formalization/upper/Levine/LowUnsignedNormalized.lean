import Levine.LowUnsignedMoveChecked
import Levine.LowUnsignedShapeChecked
import Levine.LowUnsignedGeometry

/-! The unsigned census produces a physical signed realization on the
same ambient hats. This conclusion applies to every representative,
including the ones that subsequently require signed prices. -/
namespace Levine.LowUnsigned

open Anchor CutSpace FiniteGame GraphRankOne QuotientBridge Terminal

private theorem all_moves (r : Fin 16973) : checkedMove r=true := by
  simpa only [moveAt,Nat.mod_eq_of_lt r.isLt] using
    moveAt_all r.val (Nat.zero_le _) (by simpa using r.isLt)

theorem canonical_shape (r : Fin 5732) : ShapeFacts (layout r) (canonical r) := by
  apply facts_of_check
  simpa only [shapeAt,Nat.mod_eq_of_lt r.isLt] using
    shapeAt_all r.val (Nat.zero_le _) (by simpa using r.isLt)

/-- Normalize every physical occurrence of an eligible incidence record.
The change identifies the new signed endpoints on the original hat space. -/
theorem normalize (r : Fin 16973) {n : ℕ} {i j : Point → Fin n}
    (carried : Carries (record r) i j) :
    ∃ (z : Fin 1024) (c : GraphRelabel.Change),
      (Signature.mk z.val (canonical (target r))).Realizes (c.head i j) (c.head j i) :=
  normalize_of_transport (transport_of_move (all_moves r)) _ (canonical_shape (target r)) i j carried

end Levine.LowUnsigned
