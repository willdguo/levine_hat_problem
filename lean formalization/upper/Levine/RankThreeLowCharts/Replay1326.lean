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

def terminal1326 (_ : Nat) (s : List Nat) := index1326.lookupStars (RankThreeLowData.stars 1326) s

theorem tags1326 : row1326.agrees = true := by kernel_check_true

private theorem part1326_0 : Segment (row1326.fastSlot terminal1326) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1326_4 : Segment (row1326.fastSlot terminal1326) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1326_8 : Segment (row1326.fastSlot terminal1326) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1326_12 : Segment (row1326.fastSlot terminal1326) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1326_16 : Segment (row1326.fastSlot terminal1326) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1326_20 : Segment (row1326.fastSlot terminal1326) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1326_24 : Segment (row1326.fastSlot terminal1326) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1326_28 : Segment (row1326.fastSlot terminal1326) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1326_32 : Segment (row1326.fastSlot terminal1326) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1326_36 : Segment (row1326.fastSlot terminal1326) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1326_40 : Segment (row1326.fastSlot terminal1326) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1326_44 : Segment (row1326.fastSlot terminal1326) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1326_48 : Segment (row1326.fastSlot terminal1326) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1326_52 : Segment (row1326.fastSlot terminal1326) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1326_56 : Segment (row1326.fastSlot terminal1326) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1326_60 : Segment (row1326.fastSlot terminal1326) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1326 : row1326.run terminal1326 = true :=
  row1326.run_of_fast_segment (by decide) terminal1326 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1326_0 part1326_4) (combine part1326_8 part1326_12)) (combine (combine part1326_16 part1326_20) (combine part1326_24 part1326_28))) (combine (combine (combine part1326_32 part1326_36) (combine part1326_40 part1326_44)) (combine (combine part1326_48 part1326_52) (combine part1326_56 part1326_60))))

end Levine.RankThreeLowCharts
