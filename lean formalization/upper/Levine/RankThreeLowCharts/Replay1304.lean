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

def terminal1304 (_ : Nat) (s : List Nat) := index1304.lookupStars (RankThreeLowData.stars 1304) s

theorem tags1304 : row1304.agrees = true := by kernel_check_true

private theorem part1304_0 : Segment (row1304.fastSlot terminal1304) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1304_4 : Segment (row1304.fastSlot terminal1304) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1304_8 : Segment (row1304.fastSlot terminal1304) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1304_12 : Segment (row1304.fastSlot terminal1304) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1304_16 : Segment (row1304.fastSlot terminal1304) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1304_20 : Segment (row1304.fastSlot terminal1304) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1304_24 : Segment (row1304.fastSlot terminal1304) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1304_28 : Segment (row1304.fastSlot terminal1304) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1304_32 : Segment (row1304.fastSlot terminal1304) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1304_36 : Segment (row1304.fastSlot terminal1304) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1304_40 : Segment (row1304.fastSlot terminal1304) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1304_44 : Segment (row1304.fastSlot terminal1304) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1304_48 : Segment (row1304.fastSlot terminal1304) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1304_52 : Segment (row1304.fastSlot terminal1304) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1304_56 : Segment (row1304.fastSlot terminal1304) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1304_60 : Segment (row1304.fastSlot terminal1304) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1304 : row1304.run terminal1304 = true :=
  row1304.run_of_fast_segment (by decide) terminal1304 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1304_0 part1304_4) (combine part1304_8 part1304_12)) (combine (combine part1304_16 part1304_20) (combine part1304_24 part1304_28))) (combine (combine (combine part1304_32 part1304_36) (combine part1304_40 part1304_44)) (combine (combine part1304_48 part1304_52) (combine part1304_56 part1304_60))))

end Levine.RankThreeLowCharts
