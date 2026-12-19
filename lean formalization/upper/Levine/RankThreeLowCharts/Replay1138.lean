import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data48
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1138 (_ : Nat) (s : List Nat) := index1138.lookupStars (RankThreeLowData.stars 1138) s

theorem tags1138 : row1138.agrees = true := by kernel_check_true

private theorem part1138_0 : Segment (row1138.fastSlot terminal1138) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1138_4 : Segment (row1138.fastSlot terminal1138) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1138_8 : Segment (row1138.fastSlot terminal1138) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1138_12 : Segment (row1138.fastSlot terminal1138) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1138_16 : Segment (row1138.fastSlot terminal1138) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1138_20 : Segment (row1138.fastSlot terminal1138) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1138_24 : Segment (row1138.fastSlot terminal1138) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1138_28 : Segment (row1138.fastSlot terminal1138) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1138_32 : Segment (row1138.fastSlot terminal1138) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1138_36 : Segment (row1138.fastSlot terminal1138) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1138_40 : Segment (row1138.fastSlot terminal1138) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1138_44 : Segment (row1138.fastSlot terminal1138) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1138_48 : Segment (row1138.fastSlot terminal1138) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1138_52 : Segment (row1138.fastSlot terminal1138) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1138_56 : Segment (row1138.fastSlot terminal1138) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1138_60 : Segment (row1138.fastSlot terminal1138) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1138 : row1138.run terminal1138 = true :=
  row1138.run_of_fast_segment (by decide) terminal1138 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1138_0 part1138_4) (combine part1138_8 part1138_12)) (combine (combine part1138_16 part1138_20) (combine part1138_24 part1138_28))) (combine (combine (combine part1138_32 part1138_36) (combine part1138_40 part1138_44)) (combine (combine part1138_48 part1138_52) (combine part1138_56 part1138_60))))

end Levine.RankThreeLowCharts
