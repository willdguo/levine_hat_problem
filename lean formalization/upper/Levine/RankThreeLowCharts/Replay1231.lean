import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data50
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1231 (_ : Nat) (s : List Nat) := index1231.lookupStars (RankThreeLowData.stars 1231) s

theorem tags1231 : row1231.agrees = true := by kernel_check_true

private theorem part1231_0 : Segment (row1231.fastSlot terminal1231) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1231_4 : Segment (row1231.fastSlot terminal1231) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1231_8 : Segment (row1231.fastSlot terminal1231) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1231_12 : Segment (row1231.fastSlot terminal1231) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1231_16 : Segment (row1231.fastSlot terminal1231) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1231_20 : Segment (row1231.fastSlot terminal1231) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1231_24 : Segment (row1231.fastSlot terminal1231) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1231_28 : Segment (row1231.fastSlot terminal1231) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1231_32 : Segment (row1231.fastSlot terminal1231) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1231_36 : Segment (row1231.fastSlot terminal1231) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1231_40 : Segment (row1231.fastSlot terminal1231) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1231_44 : Segment (row1231.fastSlot terminal1231) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1231_48 : Segment (row1231.fastSlot terminal1231) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1231_52 : Segment (row1231.fastSlot terminal1231) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1231_56 : Segment (row1231.fastSlot terminal1231) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1231_60 : Segment (row1231.fastSlot terminal1231) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1231 : row1231.run terminal1231 = true :=
  row1231.run_of_fast_segment (by decide) terminal1231 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1231_0 part1231_4) (combine part1231_8 part1231_12)) (combine (combine part1231_16 part1231_20) (combine part1231_24 part1231_28))) (combine (combine (combine part1231_32 part1231_36) (combine part1231_40 part1231_44)) (combine (combine part1231_48 part1231_52) (combine part1231_56 part1231_60))))

end Levine.RankThreeLowCharts
