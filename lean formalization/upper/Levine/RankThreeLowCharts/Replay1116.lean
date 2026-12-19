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

def terminal1116 (_ : Nat) (s : List Nat) := index1116.lookupStars (RankThreeLowData.stars 1116) s

theorem tags1116 : row1116.agrees = true := by kernel_check_true

private theorem part1116_0 : Segment (row1116.fastSlot terminal1116) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1116_4 : Segment (row1116.fastSlot terminal1116) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1116_8 : Segment (row1116.fastSlot terminal1116) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1116_12 : Segment (row1116.fastSlot terminal1116) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1116_16 : Segment (row1116.fastSlot terminal1116) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1116_20 : Segment (row1116.fastSlot terminal1116) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1116_24 : Segment (row1116.fastSlot terminal1116) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1116_28 : Segment (row1116.fastSlot terminal1116) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1116_32 : Segment (row1116.fastSlot terminal1116) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1116_36 : Segment (row1116.fastSlot terminal1116) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1116_40 : Segment (row1116.fastSlot terminal1116) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1116_44 : Segment (row1116.fastSlot terminal1116) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1116_48 : Segment (row1116.fastSlot terminal1116) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1116_52 : Segment (row1116.fastSlot terminal1116) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1116_56 : Segment (row1116.fastSlot terminal1116) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1116_60 : Segment (row1116.fastSlot terminal1116) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1116 : row1116.run terminal1116 = true :=
  row1116.run_of_fast_segment (by decide) terminal1116 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1116_0 part1116_4) (combine part1116_8 part1116_12)) (combine (combine part1116_16 part1116_20) (combine part1116_24 part1116_28))) (combine (combine (combine part1116_32 part1116_36) (combine part1116_40 part1116_44)) (combine (combine part1116_48 part1116_52) (combine part1116_56 part1116_60))))

end Levine.RankThreeLowCharts
