import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data47
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1086 (_ : Nat) (s : List Nat) := index1086.lookupStars (RankThreeLowData.stars 1086) s

theorem tags1086 : row1086.agrees = true := by kernel_check_true

private theorem part1086_0 : Segment (row1086.fastSlot terminal1086) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1086_4 : Segment (row1086.fastSlot terminal1086) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1086_8 : Segment (row1086.fastSlot terminal1086) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1086_12 : Segment (row1086.fastSlot terminal1086) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1086_16 : Segment (row1086.fastSlot terminal1086) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1086_20 : Segment (row1086.fastSlot terminal1086) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1086_24 : Segment (row1086.fastSlot terminal1086) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1086_28 : Segment (row1086.fastSlot terminal1086) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1086_32 : Segment (row1086.fastSlot terminal1086) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1086_36 : Segment (row1086.fastSlot terminal1086) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1086_40 : Segment (row1086.fastSlot terminal1086) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1086_44 : Segment (row1086.fastSlot terminal1086) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1086_48 : Segment (row1086.fastSlot terminal1086) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1086_52 : Segment (row1086.fastSlot terminal1086) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1086_56 : Segment (row1086.fastSlot terminal1086) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1086_60 : Segment (row1086.fastSlot terminal1086) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1086 : row1086.run terminal1086 = true :=
  row1086.run_of_fast_segment (by decide) terminal1086 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1086_0 part1086_4) (combine part1086_8 part1086_12)) (combine (combine part1086_16 part1086_20) (combine part1086_24 part1086_28))) (combine (combine (combine part1086_32 part1086_36) (combine part1086_40 part1086_44)) (combine (combine part1086_48 part1086_52) (combine part1086_56 part1086_60))))

end Levine.RankThreeLowCharts
