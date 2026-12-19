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

def terminal1040 (_ : Nat) (s : List Nat) := index1040.lookupStars (RankThreeLowData.stars 1040) s

theorem tags1040 : row1040.agrees = true := by kernel_check_true

private theorem part1040_0 : Segment (row1040.fastSlot terminal1040) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1040_4 : Segment (row1040.fastSlot terminal1040) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1040_8 : Segment (row1040.fastSlot terminal1040) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1040_12 : Segment (row1040.fastSlot terminal1040) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1040_16 : Segment (row1040.fastSlot terminal1040) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1040_20 : Segment (row1040.fastSlot terminal1040) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1040_24 : Segment (row1040.fastSlot terminal1040) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1040_28 : Segment (row1040.fastSlot terminal1040) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1040_32 : Segment (row1040.fastSlot terminal1040) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1040_36 : Segment (row1040.fastSlot terminal1040) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1040_40 : Segment (row1040.fastSlot terminal1040) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1040_44 : Segment (row1040.fastSlot terminal1040) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1040_48 : Segment (row1040.fastSlot terminal1040) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1040_52 : Segment (row1040.fastSlot terminal1040) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1040_56 : Segment (row1040.fastSlot terminal1040) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1040_60 : Segment (row1040.fastSlot terminal1040) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1040 : row1040.run terminal1040 = true :=
  row1040.run_of_fast_segment (by decide) terminal1040 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1040_0 part1040_4) (combine part1040_8 part1040_12)) (combine (combine part1040_16 part1040_20) (combine part1040_24 part1040_28))) (combine (combine (combine part1040_32 part1040_36) (combine part1040_40 part1040_44)) (combine (combine part1040_48 part1040_52) (combine part1040_56 part1040_60))))

end Levine.RankThreeLowCharts
