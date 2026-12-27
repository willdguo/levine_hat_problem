import Levine.CurrentGraphCounts
import Levine.OldMiddleRankFourMasks
import Levine.OldMiddleRankFiveMasks
import Levine.OldMiddleRankSixMasks
import Levine.Quotient.CensusBoolean

/-! Compare the original graph obligation to the compact open masks.
Equality is checked at every archive ID, including the rejected ones. -/
namespace Levine.PhysicalRemainder
open SpaceCensus
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def openBits : ℕ → ℕ
  | 4 => OldMiddleRankFour.openMask
  | 5 => OldMiddleRankFive.openMask
  | 6 => OldMiddleRankSix.openMask
  | _ => 0

private theorem compareMask {r : ℕ} (f : ℕ → Bool)
    (hf : ∀ k, k < Archive.count r → remaining r k = f k)
    (table : (List.range (Archive.count r)).all
      (fun k => f k == (openBits r).testBit k) = true)
    (k : Fin (Archive.count r)) : remaining r k.val = (openBits r).testBit k.val := by
  rw [hf k.val k.isLt]
  exact beq_iff_eq.mp (List.all_eq_true.mp table k.val (List.mem_range.mpr k.isLt))

theorem six_mask (k : Fin (Archive.count 6)) :
    remaining 6 k.val = (openBits 6).testBit k.val :=
  compareMask six six_eq (by kernel_check_true) k

theorem five_mask (k : Fin (Archive.count 5)) :
    remaining 5 k.val = (openBits 5).testBit k.val :=
  compareMask five five_eq (by kernel_check_true) k

theorem four_mask (k : Fin (Archive.count 4)) :
    remaining 4 k.val = (openBits 4).testBit k.val :=
  compareMask four four_eq (by kernel_check_true) k

theorem openBits_eq {r : ℕ} (lo : 4 ≤ r) (hi : r ≤ 6) (k : Fin (Archive.count r)) :
    remaining r k.val = (openBits r).testBit k.val := by
  rcases (show r = 4 ∨ r = 5 ∨ r = 6 by omega) with rfl | rfl | rfl
  · exact four_mask k
  · exact five_mask k
  · exact six_mask k

end Levine.PhysicalRemainder
