import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data51
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1292 (_ : Nat) (s : List Nat) := index1292.lookupStars (RankThreeLowData.stars 1292) s

theorem tags1292 : row1292.agrees = true := by kernel_check_true

private theorem part1292_0 : Segment (row1292.fastSlot terminal1292) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1292_4 : Segment (row1292.fastSlot terminal1292) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1292_8 : Segment (row1292.fastSlot terminal1292) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1292_12 : Segment (row1292.fastSlot terminal1292) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1292_16 : Segment (row1292.fastSlot terminal1292) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1292_20 : Segment (row1292.fastSlot terminal1292) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1292_24 : Segment (row1292.fastSlot terminal1292) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1292_28 : Segment (row1292.fastSlot terminal1292) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1292_32 : Segment (row1292.fastSlot terminal1292) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1292_36 : Segment (row1292.fastSlot terminal1292) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1292_40 : Segment (row1292.fastSlot terminal1292) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1292_44 : Segment (row1292.fastSlot terminal1292) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1292_48 : Segment (row1292.fastSlot terminal1292) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1292_52 : Segment (row1292.fastSlot terminal1292) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1292_56 : Segment (row1292.fastSlot terminal1292) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1292_60 : Segment (row1292.fastSlot terminal1292) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1292 : row1292.run terminal1292 = true :=
  row1292.run_of_fast_segment (by decide) terminal1292 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1292_0 part1292_4) (combine part1292_8 part1292_12)) (combine (combine part1292_16 part1292_20) (combine part1292_24 part1292_28))) (combine (combine (combine part1292_32 part1292_36) (combine part1292_40 part1292_44)) (combine (combine part1292_48 part1292_52) (combine part1292_56 part1292_60))))

end Levine.RankThreeLowCharts
