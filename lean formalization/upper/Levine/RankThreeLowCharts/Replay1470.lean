import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data53
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1470 (_ : Nat) (s : List Nat) := index1470.lookupStars (RankThreeLowData.stars 1470) s

theorem tags1470 : row1470.agrees = true := by kernel_check_true

private theorem part1470_0 : Segment (row1470.fastSlot terminal1470) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1470_4 : Segment (row1470.fastSlot terminal1470) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1470_8 : Segment (row1470.fastSlot terminal1470) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1470_12 : Segment (row1470.fastSlot terminal1470) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1470_16 : Segment (row1470.fastSlot terminal1470) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1470_20 : Segment (row1470.fastSlot terminal1470) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1470_24 : Segment (row1470.fastSlot terminal1470) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1470_28 : Segment (row1470.fastSlot terminal1470) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1470_32 : Segment (row1470.fastSlot terminal1470) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1470_36 : Segment (row1470.fastSlot terminal1470) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1470_40 : Segment (row1470.fastSlot terminal1470) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1470_44 : Segment (row1470.fastSlot terminal1470) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1470_48 : Segment (row1470.fastSlot terminal1470) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1470_52 : Segment (row1470.fastSlot terminal1470) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1470_56 : Segment (row1470.fastSlot terminal1470) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1470_60 : Segment (row1470.fastSlot terminal1470) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1470 : row1470.run terminal1470 = true :=
  row1470.run_of_fast_segment (by decide) terminal1470 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1470_0 part1470_4) (combine part1470_8 part1470_12)) (combine (combine part1470_16 part1470_20) (combine part1470_24 part1470_28))) (combine (combine (combine part1470_32 part1470_36) (combine part1470_40 part1470_44)) (combine (combine part1470_48 part1470_52) (combine part1470_56 part1470_60))))

end Levine.RankThreeLowCharts
