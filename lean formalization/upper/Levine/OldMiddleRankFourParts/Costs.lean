import Levine.MiddleRankIndex
import Levine.MiddleRankCosts
import Levine.Quotient.Archive.Dims4
import Levine.MiddleRankData.Rows4_0
import Levine.MiddleRankData.Rows4_1
import Levine.MiddleRankData.Rows4_2
import Levine.MiddleRankData.Rows4_3
import Levine.MiddleRankData.Rows4_4
import Levine.MiddleRankData.Rows4_5
import Levine.MiddleRankData.Rows4_6

namespace Levine.OldMiddleRankFour
open SpaceCensus PhysicalChartRanks MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def costs : Verified 4 := Verified.ofReceipts (MiddleRankCosts.rows4_0 ++ MiddleRankCosts.rows4_1 ++ MiddleRankCosts.rows4_2 ++ MiddleRankCosts.rows4_3 ++ MiddleRankCosts.rows4_4 ++ MiddleRankCosts.rows4_5 ++ MiddleRankCosts.rows4_6) (by
  intro k good
  have allChecked : (MiddleRankCosts.rows4_0 ++ MiddleRankCosts.rows4_1 ++ MiddleRankCosts.rows4_2 ++ MiddleRankCosts.rows4_3 ++ MiddleRankCosts.rows4_4 ++ MiddleRankCosts.rows4_5 ++ MiddleRankCosts.rows4_6).all (fun w => MiddleRankCosts.test 4 w.1 w.2) = true := by
    simp only [List.all_append, MiddleRankCosts.rows4_0_checked, MiddleRankCosts.rows4_1_checked, MiddleRankCosts.rows4_2_checked, MiddleRankCosts.rows4_3_checked, MiddleRankCosts.rows4_4_checked, MiddleRankCosts.rows4_5_checked, MiddleRankCosts.rows4_6_checked, Bool.and_true]
  obtain ⟨w, mem, eq⟩ := List.any_eq_true.mp good
  have index : w.1 = k.val := beq_iff_eq.mp eq
  have pass := List.all_eq_true.mp allChecked w mem
  rw [index] at pass
  intro n
  exact @MiddleRankCosts.checked 4 k.val (Archive.dims4 k.val (Nat.zero_le _) k.isLt) w.2 pass n)

end Levine.OldMiddleRankFour
