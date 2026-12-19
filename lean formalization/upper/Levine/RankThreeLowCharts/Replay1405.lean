import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data53
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1405 (_ : Nat) (s : List Nat) := index1405.lookupStars (RankThreeLowData.stars 1405) s

theorem tags1405 : row1405.agrees = true := by kernel_check_true

private theorem part1405_0 : Segment (row1405.fastSlot terminal1405) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1405_4 : Segment (row1405.fastSlot terminal1405) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1405_8 : Segment (row1405.fastSlot terminal1405) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1405_12 : Segment (row1405.fastSlot terminal1405) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1405_16 : Segment (row1405.fastSlot terminal1405) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1405_20 : Segment (row1405.fastSlot terminal1405) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1405_24 : Segment (row1405.fastSlot terminal1405) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1405_28 : Segment (row1405.fastSlot terminal1405) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1405_32 : Segment (row1405.fastSlot terminal1405) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1405_36 : Segment (row1405.fastSlot terminal1405) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1405_40 : Segment (row1405.fastSlot terminal1405) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1405_44 : Segment (row1405.fastSlot terminal1405) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1405_48 : Segment (row1405.fastSlot terminal1405) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1405_52 : Segment (row1405.fastSlot terminal1405) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1405_56 : Segment (row1405.fastSlot terminal1405) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1405_60 : Segment (row1405.fastSlot terminal1405) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1405 : row1405.run terminal1405 = true :=
  row1405.run_of_fast_segment (by decide) terminal1405 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1405_0 part1405_4) (combine part1405_8 part1405_12)) (combine (combine part1405_16 part1405_20) (combine part1405_24 part1405_28))) (combine (combine (combine part1405_32 part1405_36) (combine part1405_40 part1405_44)) (combine (combine part1405_48 part1405_52) (combine part1405_56 part1405_60))))

end Levine.RankThreeLowCharts
