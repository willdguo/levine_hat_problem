import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data49
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1193 (_ : Nat) (s : List Nat) := index1193.lookupStars (RankThreeLowData.stars 1193) s

theorem tags1193 : row1193.agrees = true := by kernel_check_true

private theorem part1193_0 : Segment (row1193.fastSlot terminal1193) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1193_4 : Segment (row1193.fastSlot terminal1193) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1193_8 : Segment (row1193.fastSlot terminal1193) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1193_12 : Segment (row1193.fastSlot terminal1193) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1193_16 : Segment (row1193.fastSlot terminal1193) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1193_20 : Segment (row1193.fastSlot terminal1193) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1193_24 : Segment (row1193.fastSlot terminal1193) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1193_28 : Segment (row1193.fastSlot terminal1193) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1193_32 : Segment (row1193.fastSlot terminal1193) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1193_36 : Segment (row1193.fastSlot terminal1193) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1193_40 : Segment (row1193.fastSlot terminal1193) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1193_44 : Segment (row1193.fastSlot terminal1193) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1193_48 : Segment (row1193.fastSlot terminal1193) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1193_52 : Segment (row1193.fastSlot terminal1193) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1193_56 : Segment (row1193.fastSlot terminal1193) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1193_60 : Segment (row1193.fastSlot terminal1193) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1193 : row1193.run terminal1193 = true :=
  row1193.run_of_fast_segment (by decide) terminal1193 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1193_0 part1193_4) (combine part1193_8 part1193_12)) (combine (combine part1193_16 part1193_20) (combine part1193_24 part1193_28))) (combine (combine (combine part1193_32 part1193_36) (combine part1193_40 part1193_44)) (combine (combine part1193_48 part1193_52) (combine part1193_56 part1193_60))))

end Levine.RankThreeLowCharts
