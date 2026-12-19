import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data00
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal2 (_ : Nat) (s : List Nat) := index2.lookupStars (RankThreeLowData.stars 2) s

theorem tags2 : row2.agrees = true := by kernel_check_true

private theorem part2_0 : Segment (row2.fastSlot terminal2) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part2_4 : Segment (row2.fastSlot terminal2) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part2_8 : Segment (row2.fastSlot terminal2) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part2_12 : Segment (row2.fastSlot terminal2) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part2_16 : Segment (row2.fastSlot terminal2) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part2_20 : Segment (row2.fastSlot terminal2) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part2_24 : Segment (row2.fastSlot terminal2) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part2_28 : Segment (row2.fastSlot terminal2) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part2_32 : Segment (row2.fastSlot terminal2) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part2_36 : Segment (row2.fastSlot terminal2) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part2_40 : Segment (row2.fastSlot terminal2) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part2_44 : Segment (row2.fastSlot terminal2) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part2_48 : Segment (row2.fastSlot terminal2) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part2_52 : Segment (row2.fastSlot terminal2) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part2_56 : Segment (row2.fastSlot terminal2) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part2_60 : Segment (row2.fastSlot terminal2) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay2 : row2.run terminal2 = true :=
  row2.run_of_fast_segment (by decide) terminal2 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part2_0 part2_4) (combine part2_8 part2_12)) (combine (combine part2_16 part2_20) (combine part2_24 part2_28))) (combine (combine (combine part2_32 part2_36) (combine part2_40 part2_44)) (combine (combine part2_48 part2_52) (combine part2_56 part2_60))))

end Levine.RankThreeLowCharts
