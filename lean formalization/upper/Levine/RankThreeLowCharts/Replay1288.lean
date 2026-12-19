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

def terminal1288 (_ : Nat) (s : List Nat) := index1288.lookupStars (RankThreeLowData.stars 1288) s

theorem tags1288 : row1288.agrees = true := by kernel_check_true

private theorem part1288_0 : Segment (row1288.fastSlot terminal1288) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1288_4 : Segment (row1288.fastSlot terminal1288) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1288_8 : Segment (row1288.fastSlot terminal1288) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1288_12 : Segment (row1288.fastSlot terminal1288) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1288_16 : Segment (row1288.fastSlot terminal1288) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1288_20 : Segment (row1288.fastSlot terminal1288) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1288_24 : Segment (row1288.fastSlot terminal1288) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1288_28 : Segment (row1288.fastSlot terminal1288) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1288_32 : Segment (row1288.fastSlot terminal1288) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1288_36 : Segment (row1288.fastSlot terminal1288) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1288_40 : Segment (row1288.fastSlot terminal1288) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1288_44 : Segment (row1288.fastSlot terminal1288) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1288_48 : Segment (row1288.fastSlot terminal1288) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1288_52 : Segment (row1288.fastSlot terminal1288) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1288_56 : Segment (row1288.fastSlot terminal1288) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1288_60 : Segment (row1288.fastSlot terminal1288) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1288 : row1288.run terminal1288 = true :=
  row1288.run_of_fast_segment (by decide) terminal1288 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1288_0 part1288_4) (combine part1288_8 part1288_12)) (combine (combine part1288_16 part1288_20) (combine part1288_24 part1288_28))) (combine (combine (combine part1288_32 part1288_36) (combine part1288_40 part1288_44)) (combine (combine part1288_48 part1288_52) (combine part1288_56 part1288_60))))

end Levine.RankThreeLowCharts
