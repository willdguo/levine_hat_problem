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

def terminal1479 (_ : Nat) (s : List Nat) := index1479.lookupStars (RankThreeLowData.stars 1479) s

theorem tags1479 : row1479.agrees = true := by kernel_check_true

private theorem part1479_0 : Segment (row1479.fastSlot terminal1479) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1479_4 : Segment (row1479.fastSlot terminal1479) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1479_8 : Segment (row1479.fastSlot terminal1479) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1479_12 : Segment (row1479.fastSlot terminal1479) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1479_16 : Segment (row1479.fastSlot terminal1479) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1479_20 : Segment (row1479.fastSlot terminal1479) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1479_24 : Segment (row1479.fastSlot terminal1479) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1479_28 : Segment (row1479.fastSlot terminal1479) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1479_32 : Segment (row1479.fastSlot terminal1479) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1479_36 : Segment (row1479.fastSlot terminal1479) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1479_40 : Segment (row1479.fastSlot terminal1479) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1479_44 : Segment (row1479.fastSlot terminal1479) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1479_48 : Segment (row1479.fastSlot terminal1479) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1479_52 : Segment (row1479.fastSlot terminal1479) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1479_56 : Segment (row1479.fastSlot terminal1479) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1479_60 : Segment (row1479.fastSlot terminal1479) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1479 : row1479.run terminal1479 = true :=
  row1479.run_of_fast_segment (by decide) terminal1479 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1479_0 part1479_4) (combine part1479_8 part1479_12)) (combine (combine part1479_16 part1479_20) (combine part1479_24 part1479_28))) (combine (combine (combine part1479_32 part1479_36) (combine part1479_40 part1479_44)) (combine (combine part1479_48 part1479_52) (combine part1479_56 part1479_60))))

end Levine.RankThreeLowCharts
