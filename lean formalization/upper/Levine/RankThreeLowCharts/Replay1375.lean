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

def terminal1375 (_ : Nat) (s : List Nat) := index1375.lookupStars (RankThreeLowData.stars 1375) s

theorem tags1375 : row1375.agrees = true := by kernel_check_true

private theorem part1375_0 : Segment (row1375.fastSlot terminal1375) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1375_4 : Segment (row1375.fastSlot terminal1375) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1375_8 : Segment (row1375.fastSlot terminal1375) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1375_12 : Segment (row1375.fastSlot terminal1375) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1375_16 : Segment (row1375.fastSlot terminal1375) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1375_20 : Segment (row1375.fastSlot terminal1375) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1375_24 : Segment (row1375.fastSlot terminal1375) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1375_28 : Segment (row1375.fastSlot terminal1375) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1375_32 : Segment (row1375.fastSlot terminal1375) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1375_36 : Segment (row1375.fastSlot terminal1375) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1375_40 : Segment (row1375.fastSlot terminal1375) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1375_44 : Segment (row1375.fastSlot terminal1375) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1375_48 : Segment (row1375.fastSlot terminal1375) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1375_52 : Segment (row1375.fastSlot terminal1375) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1375_56 : Segment (row1375.fastSlot terminal1375) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1375_60 : Segment (row1375.fastSlot terminal1375) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1375 : row1375.run terminal1375 = true :=
  row1375.run_of_fast_segment (by decide) terminal1375 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1375_0 part1375_4) (combine part1375_8 part1375_12)) (combine (combine part1375_16 part1375_20) (combine part1375_24 part1375_28))) (combine (combine (combine part1375_32 part1375_36) (combine part1375_40 part1375_44)) (combine (combine part1375_48 part1375_52) (combine part1375_56 part1375_60))))

end Levine.RankThreeLowCharts
