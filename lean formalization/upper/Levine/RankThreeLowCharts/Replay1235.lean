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

def terminal1235 (_ : Nat) (s : List Nat) := index1235.lookupStars (RankThreeLowData.stars 1235) s

theorem tags1235 : row1235.agrees = true := by kernel_check_true

private theorem part1235_0 : Segment (row1235.fastSlot terminal1235) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1235_4 : Segment (row1235.fastSlot terminal1235) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1235_8 : Segment (row1235.fastSlot terminal1235) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1235_12 : Segment (row1235.fastSlot terminal1235) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1235_16 : Segment (row1235.fastSlot terminal1235) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1235_20 : Segment (row1235.fastSlot terminal1235) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1235_24 : Segment (row1235.fastSlot terminal1235) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1235_28 : Segment (row1235.fastSlot terminal1235) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1235_32 : Segment (row1235.fastSlot terminal1235) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1235_36 : Segment (row1235.fastSlot terminal1235) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1235_40 : Segment (row1235.fastSlot terminal1235) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1235_44 : Segment (row1235.fastSlot terminal1235) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1235_48 : Segment (row1235.fastSlot terminal1235) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1235_52 : Segment (row1235.fastSlot terminal1235) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1235_56 : Segment (row1235.fastSlot terminal1235) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1235_60 : Segment (row1235.fastSlot terminal1235) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1235 : row1235.run terminal1235 = true :=
  row1235.run_of_fast_segment (by decide) terminal1235 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1235_0 part1235_4) (combine part1235_8 part1235_12)) (combine (combine part1235_16 part1235_20) (combine part1235_24 part1235_28))) (combine (combine (combine part1235_32 part1235_36) (combine part1235_40 part1235_44)) (combine (combine part1235_48 part1235_52) (combine part1235_56 part1235_60))))

end Levine.RankThreeLowCharts
