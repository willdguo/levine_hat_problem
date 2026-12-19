import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data52
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1325 (_ : Nat) (s : List Nat) := index1325.lookupStars (RankThreeLowData.stars 1325) s

theorem tags1325 : row1325.agrees = true := by kernel_check_true

private theorem part1325_0 : Segment (row1325.fastSlot terminal1325) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1325_4 : Segment (row1325.fastSlot terminal1325) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1325_8 : Segment (row1325.fastSlot terminal1325) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1325_12 : Segment (row1325.fastSlot terminal1325) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1325_16 : Segment (row1325.fastSlot terminal1325) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1325_20 : Segment (row1325.fastSlot terminal1325) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1325_24 : Segment (row1325.fastSlot terminal1325) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1325_28 : Segment (row1325.fastSlot terminal1325) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1325_32 : Segment (row1325.fastSlot terminal1325) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1325_36 : Segment (row1325.fastSlot terminal1325) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1325_40 : Segment (row1325.fastSlot terminal1325) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1325_44 : Segment (row1325.fastSlot terminal1325) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1325_48 : Segment (row1325.fastSlot terminal1325) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1325_52 : Segment (row1325.fastSlot terminal1325) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1325_56 : Segment (row1325.fastSlot terminal1325) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1325_60 : Segment (row1325.fastSlot terminal1325) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1325 : row1325.run terminal1325 = true :=
  row1325.run_of_fast_segment (by decide) terminal1325 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1325_0 part1325_4) (combine part1325_8 part1325_12)) (combine (combine part1325_16 part1325_20) (combine part1325_24 part1325_28))) (combine (combine (combine part1325_32 part1325_36) (combine part1325_40 part1325_44)) (combine (combine part1325_48 part1325_52) (combine part1325_56 part1325_60))))

end Levine.RankThreeLowCharts
