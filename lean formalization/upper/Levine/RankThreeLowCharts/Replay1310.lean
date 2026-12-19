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

def terminal1310 (_ : Nat) (s : List Nat) := index1310.lookupStars (RankThreeLowData.stars 1310) s

theorem tags1310 : row1310.agrees = true := by kernel_check_true

private theorem part1310_0 : Segment (row1310.fastSlot terminal1310) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1310_4 : Segment (row1310.fastSlot terminal1310) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1310_8 : Segment (row1310.fastSlot terminal1310) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1310_12 : Segment (row1310.fastSlot terminal1310) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1310_16 : Segment (row1310.fastSlot terminal1310) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1310_20 : Segment (row1310.fastSlot terminal1310) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1310_24 : Segment (row1310.fastSlot terminal1310) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1310_28 : Segment (row1310.fastSlot terminal1310) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1310_32 : Segment (row1310.fastSlot terminal1310) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1310_36 : Segment (row1310.fastSlot terminal1310) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1310_40 : Segment (row1310.fastSlot terminal1310) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1310_44 : Segment (row1310.fastSlot terminal1310) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1310_48 : Segment (row1310.fastSlot terminal1310) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1310_52 : Segment (row1310.fastSlot terminal1310) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1310_56 : Segment (row1310.fastSlot terminal1310) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1310_60 : Segment (row1310.fastSlot terminal1310) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1310 : row1310.run terminal1310 = true :=
  row1310.run_of_fast_segment (by decide) terminal1310 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1310_0 part1310_4) (combine part1310_8 part1310_12)) (combine (combine part1310_16 part1310_20) (combine part1310_24 part1310_28))) (combine (combine (combine part1310_32 part1310_36) (combine part1310_40 part1310_44)) (combine (combine part1310_48 part1310_52) (combine part1310_56 part1310_60))))

end Levine.RankThreeLowCharts
