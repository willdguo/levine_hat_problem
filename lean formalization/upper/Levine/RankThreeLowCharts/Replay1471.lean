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

def terminal1471 (_ : Nat) (s : List Nat) := index1471.lookupStars (RankThreeLowData.stars 1471) s

theorem tags1471 : row1471.agrees = true := by kernel_check_true

private theorem part1471_0 : Segment (row1471.fastSlot terminal1471) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1471_4 : Segment (row1471.fastSlot terminal1471) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1471_8 : Segment (row1471.fastSlot terminal1471) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1471_12 : Segment (row1471.fastSlot terminal1471) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1471_16 : Segment (row1471.fastSlot terminal1471) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1471_20 : Segment (row1471.fastSlot terminal1471) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1471_24 : Segment (row1471.fastSlot terminal1471) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1471_28 : Segment (row1471.fastSlot terminal1471) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1471_32 : Segment (row1471.fastSlot terminal1471) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1471_36 : Segment (row1471.fastSlot terminal1471) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1471_40 : Segment (row1471.fastSlot terminal1471) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1471_44 : Segment (row1471.fastSlot terminal1471) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1471_48 : Segment (row1471.fastSlot terminal1471) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1471_52 : Segment (row1471.fastSlot terminal1471) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1471_56 : Segment (row1471.fastSlot terminal1471) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1471_60 : Segment (row1471.fastSlot terminal1471) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1471 : row1471.run terminal1471 = true :=
  row1471.run_of_fast_segment (by decide) terminal1471 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1471_0 part1471_4) (combine part1471_8 part1471_12)) (combine (combine part1471_16 part1471_20) (combine part1471_24 part1471_28))) (combine (combine (combine part1471_32 part1471_36) (combine part1471_40 part1471_44)) (combine (combine part1471_48 part1471_52) (combine part1471_56 part1471_60))))

end Levine.RankThreeLowCharts
