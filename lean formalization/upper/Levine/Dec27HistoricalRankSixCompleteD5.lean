import Levine.Dec26PriorSixExisting

namespace Levine.Dec27HistoricalRankSixCompleteD5
open SpaceCensus PhysicalChartRanks MiddleRankIndex

def earlierMask : Nat := 0x108001401204200a0080101010000000000e0400400c01018d9e00822100400910004022000004048000008121001000058638030400c2001042230000000010000004000000004480801c0e040400100

theorem checked (k : Fin (Archive.count 6)) (h : earlierMask.testBit k.val = true) :
    Checked (Archive.basis 6 k.val) := by
  intro n
  exact Dec26PriorSixExisting.checked k h

end Levine.Dec27HistoricalRankSixCompleteD5
