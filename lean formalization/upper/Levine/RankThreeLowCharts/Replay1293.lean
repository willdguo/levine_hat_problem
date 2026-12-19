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

def terminal1293 (_ : Nat) (s : List Nat) := index1293.lookupStars (RankThreeLowData.stars 1293) s

theorem tags1293 : row1293.agrees = true := by kernel_check_true

private theorem part1293_0 : Segment (row1293.fastSlot terminal1293) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1293_4 : Segment (row1293.fastSlot terminal1293) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1293_8 : Segment (row1293.fastSlot terminal1293) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1293_12 : Segment (row1293.fastSlot terminal1293) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1293_16 : Segment (row1293.fastSlot terminal1293) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1293_20 : Segment (row1293.fastSlot terminal1293) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1293_24 : Segment (row1293.fastSlot terminal1293) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1293_28 : Segment (row1293.fastSlot terminal1293) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1293_32 : Segment (row1293.fastSlot terminal1293) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1293_36 : Segment (row1293.fastSlot terminal1293) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1293_40 : Segment (row1293.fastSlot terminal1293) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1293_44 : Segment (row1293.fastSlot terminal1293) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1293_48 : Segment (row1293.fastSlot terminal1293) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1293_52 : Segment (row1293.fastSlot terminal1293) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1293_56 : Segment (row1293.fastSlot terminal1293) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1293_60 : Segment (row1293.fastSlot terminal1293) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1293 : row1293.run terminal1293 = true :=
  row1293.run_of_fast_segment (by decide) terminal1293 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1293_0 part1293_4) (combine part1293_8 part1293_12)) (combine (combine part1293_16 part1293_20) (combine part1293_24 part1293_28))) (combine (combine (combine part1293_32 part1293_36) (combine part1293_40 part1293_44)) (combine (combine part1293_48 part1293_52) (combine part1293_56 part1293_60))))

end Levine.RankThreeLowCharts
