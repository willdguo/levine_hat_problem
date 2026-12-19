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

def terminal1478 (_ : Nat) (s : List Nat) := index1478.lookupStars (RankThreeLowData.stars 1478) s

theorem tags1478 : row1478.agrees = true := by kernel_check_true

private theorem part1478_0 : Segment (row1478.fastSlot terminal1478) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1478_4 : Segment (row1478.fastSlot terminal1478) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1478_8 : Segment (row1478.fastSlot terminal1478) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1478_12 : Segment (row1478.fastSlot terminal1478) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1478_16 : Segment (row1478.fastSlot terminal1478) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1478_20 : Segment (row1478.fastSlot terminal1478) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1478_24 : Segment (row1478.fastSlot terminal1478) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1478_28 : Segment (row1478.fastSlot terminal1478) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1478_32 : Segment (row1478.fastSlot terminal1478) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1478_36 : Segment (row1478.fastSlot terminal1478) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1478_40 : Segment (row1478.fastSlot terminal1478) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1478_44 : Segment (row1478.fastSlot terminal1478) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1478_48 : Segment (row1478.fastSlot terminal1478) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1478_52 : Segment (row1478.fastSlot terminal1478) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1478_56 : Segment (row1478.fastSlot terminal1478) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1478_60 : Segment (row1478.fastSlot terminal1478) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1478 : row1478.run terminal1478 = true :=
  row1478.run_of_fast_segment (by decide) terminal1478 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1478_0 part1478_4) (combine part1478_8 part1478_12)) (combine (combine part1478_16 part1478_20) (combine part1478_24 part1478_28))) (combine (combine (combine part1478_32 part1478_36) (combine part1478_40 part1478_44)) (combine (combine part1478_48 part1478_52) (combine part1478_56 part1478_60))))

end Levine.RankThreeLowCharts
