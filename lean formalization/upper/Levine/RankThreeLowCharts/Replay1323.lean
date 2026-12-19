import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data52
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1323 (_ : Nat) (s : List Nat) := index1323.lookupStars (RankThreeLowData.stars 1323) s

theorem tags1323 : row1323.agrees = true := by kernel_check_true

private theorem part1323_0 : Segment (row1323.fastSlot terminal1323) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1323_4 : Segment (row1323.fastSlot terminal1323) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1323_8 : Segment (row1323.fastSlot terminal1323) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1323_12 : Segment (row1323.fastSlot terminal1323) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1323_16 : Segment (row1323.fastSlot terminal1323) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1323_20 : Segment (row1323.fastSlot terminal1323) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1323_24 : Segment (row1323.fastSlot terminal1323) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1323_28 : Segment (row1323.fastSlot terminal1323) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1323_32 : Segment (row1323.fastSlot terminal1323) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1323_36 : Segment (row1323.fastSlot terminal1323) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1323_40 : Segment (row1323.fastSlot terminal1323) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1323_44 : Segment (row1323.fastSlot terminal1323) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1323_48 : Segment (row1323.fastSlot terminal1323) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1323_52 : Segment (row1323.fastSlot terminal1323) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1323_56 : Segment (row1323.fastSlot terminal1323) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1323_60 : Segment (row1323.fastSlot terminal1323) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1323 : row1323.run terminal1323 = true :=
  row1323.run_of_fast_segment (by decide) terminal1323 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1323_0 part1323_4) (combine part1323_8 part1323_12)) (combine (combine part1323_16 part1323_20) (combine part1323_24 part1323_28))) (combine (combine (combine part1323_32 part1323_36) (combine part1323_40 part1323_44)) (combine (combine part1323_48 part1323_52) (combine part1323_56 part1323_60))))

end Levine.RankThreeLowCharts
