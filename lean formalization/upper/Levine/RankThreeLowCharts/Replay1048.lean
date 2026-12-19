import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data46
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1048 (_ : Nat) (s : List Nat) := index1048.lookupStars (RankThreeLowData.stars 1048) s

theorem tags1048 : row1048.agrees = true := by kernel_check_true

private theorem part1048_0 : Segment (row1048.fastSlot terminal1048) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1048_4 : Segment (row1048.fastSlot terminal1048) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1048_8 : Segment (row1048.fastSlot terminal1048) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1048_12 : Segment (row1048.fastSlot terminal1048) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1048_16 : Segment (row1048.fastSlot terminal1048) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1048_20 : Segment (row1048.fastSlot terminal1048) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1048_24 : Segment (row1048.fastSlot terminal1048) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1048_28 : Segment (row1048.fastSlot terminal1048) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1048_32 : Segment (row1048.fastSlot terminal1048) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1048_36 : Segment (row1048.fastSlot terminal1048) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1048_40 : Segment (row1048.fastSlot terminal1048) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1048_44 : Segment (row1048.fastSlot terminal1048) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1048_48 : Segment (row1048.fastSlot terminal1048) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1048_52 : Segment (row1048.fastSlot terminal1048) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1048_56 : Segment (row1048.fastSlot terminal1048) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1048_60 : Segment (row1048.fastSlot terminal1048) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1048 : row1048.run terminal1048 = true :=
  row1048.run_of_fast_segment (by decide) terminal1048 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1048_0 part1048_4) (combine part1048_8 part1048_12)) (combine (combine part1048_16 part1048_20) (combine part1048_24 part1048_28))) (combine (combine (combine part1048_32 part1048_36) (combine part1048_40 part1048_44)) (combine (combine part1048_48 part1048_52) (combine part1048_56 part1048_60))))

end Levine.RankThreeLowCharts
