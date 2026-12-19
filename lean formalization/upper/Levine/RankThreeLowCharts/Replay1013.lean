import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data44
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1013 (_ : Nat) (s : List Nat) := index1013.lookupStars (RankThreeLowData.stars 1013) s

theorem tags1013 : row1013.agrees = true := by kernel_check_true

private theorem part1013_0 : Segment (row1013.fastSlot terminal1013) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1013_4 : Segment (row1013.fastSlot terminal1013) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1013_8 : Segment (row1013.fastSlot terminal1013) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1013_12 : Segment (row1013.fastSlot terminal1013) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1013_16 : Segment (row1013.fastSlot terminal1013) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1013_20 : Segment (row1013.fastSlot terminal1013) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1013_24 : Segment (row1013.fastSlot terminal1013) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1013_28 : Segment (row1013.fastSlot terminal1013) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1013_32 : Segment (row1013.fastSlot terminal1013) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1013_36 : Segment (row1013.fastSlot terminal1013) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1013_40 : Segment (row1013.fastSlot terminal1013) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1013_44 : Segment (row1013.fastSlot terminal1013) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1013_48 : Segment (row1013.fastSlot terminal1013) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1013_52 : Segment (row1013.fastSlot terminal1013) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1013_56 : Segment (row1013.fastSlot terminal1013) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1013_60 : Segment (row1013.fastSlot terminal1013) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1013 : row1013.run terminal1013 = true :=
  row1013.run_of_fast_segment (by decide) terminal1013 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1013_0 part1013_4) (combine part1013_8 part1013_12)) (combine (combine part1013_16 part1013_20) (combine part1013_24 part1013_28))) (combine (combine (combine part1013_32 part1013_36) (combine part1013_40 part1013_44)) (combine (combine part1013_48 part1013_52) (combine part1013_56 part1013_60))))

end Levine.RankThreeLowCharts
