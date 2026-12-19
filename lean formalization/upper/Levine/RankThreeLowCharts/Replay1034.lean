import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data45
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1034 (_ : Nat) (s : List Nat) := index1034.lookupStars (RankThreeLowData.stars 1034) s

theorem tags1034 : row1034.agrees = true := by kernel_check_true

private theorem part1034_0 : Segment (row1034.fastSlot terminal1034) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1034_4 : Segment (row1034.fastSlot terminal1034) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1034_8 : Segment (row1034.fastSlot terminal1034) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1034_12 : Segment (row1034.fastSlot terminal1034) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1034_16 : Segment (row1034.fastSlot terminal1034) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1034_20 : Segment (row1034.fastSlot terminal1034) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1034_24 : Segment (row1034.fastSlot terminal1034) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1034_28 : Segment (row1034.fastSlot terminal1034) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1034_32 : Segment (row1034.fastSlot terminal1034) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1034_36 : Segment (row1034.fastSlot terminal1034) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1034_40 : Segment (row1034.fastSlot terminal1034) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1034_44 : Segment (row1034.fastSlot terminal1034) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1034_48 : Segment (row1034.fastSlot terminal1034) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1034_52 : Segment (row1034.fastSlot terminal1034) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1034_56 : Segment (row1034.fastSlot terminal1034) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1034_60 : Segment (row1034.fastSlot terminal1034) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1034 : row1034.run terminal1034 = true :=
  row1034.run_of_fast_segment (by decide) terminal1034 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1034_0 part1034_4) (combine part1034_8 part1034_12)) (combine (combine part1034_16 part1034_20) (combine part1034_24 part1034_28))) (combine (combine (combine part1034_32 part1034_36) (combine part1034_40 part1034_44)) (combine (combine part1034_48 part1034_52) (combine part1034_56 part1034_60))))

end Levine.RankThreeLowCharts
