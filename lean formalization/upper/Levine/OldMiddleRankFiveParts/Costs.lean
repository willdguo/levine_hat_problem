import Levine.MiddleRankIndex
import Levine.MiddleRankCosts
import Levine.Quotient.Archive.Dims5
import Levine.MiddleRankData.Rows5_0

namespace Levine.OldMiddleRankFive
open SpaceCensus PhysicalChartRanks MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def costs : Verified 5 := Verified.ofReceipts (MiddleRankCosts.rows5_0) (by
  intro k good
  have allChecked : (MiddleRankCosts.rows5_0).all (fun w => MiddleRankCosts.test 5 w.1 w.2) = true := by
    simp only [List.all_append, MiddleRankCosts.rows5_0_checked, Bool.and_true]
  obtain ⟨w, mem, eq⟩ := List.any_eq_true.mp good
  have index : w.1 = k.val := beq_iff_eq.mp eq
  have pass := List.all_eq_true.mp allChecked w mem
  rw [index] at pass
  intro n
  exact @MiddleRankCosts.checked 5 k.val (Archive.dims5 k.val (Nat.zero_le _) k.isLt) w.2 pass n)

end Levine.OldMiddleRankFive
