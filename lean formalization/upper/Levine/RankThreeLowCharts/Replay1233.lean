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

def terminal1233 (_ : Nat) (s : List Nat) := index1233.lookupStars (RankThreeLowData.stars 1233) s

theorem tags1233 : row1233.agrees = true := by kernel_check_true

private theorem part1233_0 : Segment (row1233.fastSlot terminal1233) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1233_4 : Segment (row1233.fastSlot terminal1233) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1233_8 : Segment (row1233.fastSlot terminal1233) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1233_12 : Segment (row1233.fastSlot terminal1233) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1233_16 : Segment (row1233.fastSlot terminal1233) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1233_20 : Segment (row1233.fastSlot terminal1233) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1233_24 : Segment (row1233.fastSlot terminal1233) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1233_28 : Segment (row1233.fastSlot terminal1233) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1233_32 : Segment (row1233.fastSlot terminal1233) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1233_36 : Segment (row1233.fastSlot terminal1233) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1233_40 : Segment (row1233.fastSlot terminal1233) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1233_44 : Segment (row1233.fastSlot terminal1233) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1233_48 : Segment (row1233.fastSlot terminal1233) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1233_52 : Segment (row1233.fastSlot terminal1233) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1233_56 : Segment (row1233.fastSlot terminal1233) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1233_60 : Segment (row1233.fastSlot terminal1233) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1233 : row1233.run terminal1233 = true :=
  row1233.run_of_fast_segment (by decide) terminal1233 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1233_0 part1233_4) (combine part1233_8 part1233_12)) (combine (combine part1233_16 part1233_20) (combine part1233_24 part1233_28))) (combine (combine (combine part1233_32 part1233_36) (combine part1233_40 part1233_44)) (combine (combine part1233_48 part1233_52) (combine part1233_56 part1233_60))))

end Levine.RankThreeLowCharts
