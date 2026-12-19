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

def terminal1298 (_ : Nat) (s : List Nat) := index1298.lookupStars (RankThreeLowData.stars 1298) s

theorem tags1298 : row1298.agrees = true := by kernel_check_true

private theorem part1298_0 : Segment (row1298.fastSlot terminal1298) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1298_4 : Segment (row1298.fastSlot terminal1298) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1298_8 : Segment (row1298.fastSlot terminal1298) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1298_12 : Segment (row1298.fastSlot terminal1298) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1298_16 : Segment (row1298.fastSlot terminal1298) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1298_20 : Segment (row1298.fastSlot terminal1298) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1298_24 : Segment (row1298.fastSlot terminal1298) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1298_28 : Segment (row1298.fastSlot terminal1298) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1298_32 : Segment (row1298.fastSlot terminal1298) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1298_36 : Segment (row1298.fastSlot terminal1298) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1298_40 : Segment (row1298.fastSlot terminal1298) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1298_44 : Segment (row1298.fastSlot terminal1298) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1298_48 : Segment (row1298.fastSlot terminal1298) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1298_52 : Segment (row1298.fastSlot terminal1298) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1298_56 : Segment (row1298.fastSlot terminal1298) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1298_60 : Segment (row1298.fastSlot terminal1298) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1298 : row1298.run terminal1298 = true :=
  row1298.run_of_fast_segment (by decide) terminal1298 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1298_0 part1298_4) (combine part1298_8 part1298_12)) (combine (combine part1298_16 part1298_20) (combine part1298_24 part1298_28))) (combine (combine (combine part1298_32 part1298_36) (combine part1298_40 part1298_44)) (combine (combine part1298_48 part1298_52) (combine part1298_56 part1298_60))))

end Levine.RankThreeLowCharts
