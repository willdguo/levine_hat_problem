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

def terminal1272 (_ : Nat) (s : List Nat) := index1272.lookupStars (RankThreeLowData.stars 1272) s

theorem tags1272 : row1272.agrees = true := by kernel_check_true

private theorem part1272_0 : Segment (row1272.fastSlot terminal1272) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1272_4 : Segment (row1272.fastSlot terminal1272) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1272_8 : Segment (row1272.fastSlot terminal1272) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1272_12 : Segment (row1272.fastSlot terminal1272) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1272_16 : Segment (row1272.fastSlot terminal1272) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1272_20 : Segment (row1272.fastSlot terminal1272) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1272_24 : Segment (row1272.fastSlot terminal1272) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1272_28 : Segment (row1272.fastSlot terminal1272) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1272_32 : Segment (row1272.fastSlot terminal1272) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1272_36 : Segment (row1272.fastSlot terminal1272) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1272_40 : Segment (row1272.fastSlot terminal1272) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1272_44 : Segment (row1272.fastSlot terminal1272) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1272_48 : Segment (row1272.fastSlot terminal1272) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1272_52 : Segment (row1272.fastSlot terminal1272) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1272_56 : Segment (row1272.fastSlot terminal1272) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1272_60 : Segment (row1272.fastSlot terminal1272) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1272 : row1272.run terminal1272 = true :=
  row1272.run_of_fast_segment (by decide) terminal1272 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1272_0 part1272_4) (combine part1272_8 part1272_12)) (combine (combine part1272_16 part1272_20) (combine part1272_24 part1272_28))) (combine (combine (combine part1272_32 part1272_36) (combine part1272_40 part1272_44)) (combine (combine part1272_48 part1272_52) (combine part1272_56 part1272_60))))

end Levine.RankThreeLowCharts
