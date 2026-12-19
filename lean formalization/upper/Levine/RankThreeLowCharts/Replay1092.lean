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

def terminal1092 (_ : Nat) (s : List Nat) := index1092.lookupStars (RankThreeLowData.stars 1092) s

theorem tags1092 : row1092.agrees = true := by kernel_check_true

private theorem part1092_0 : Segment (row1092.fastSlot terminal1092) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1092_4 : Segment (row1092.fastSlot terminal1092) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1092_8 : Segment (row1092.fastSlot terminal1092) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1092_12 : Segment (row1092.fastSlot terminal1092) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1092_16 : Segment (row1092.fastSlot terminal1092) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1092_20 : Segment (row1092.fastSlot terminal1092) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1092_24 : Segment (row1092.fastSlot terminal1092) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1092_28 : Segment (row1092.fastSlot terminal1092) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1092_32 : Segment (row1092.fastSlot terminal1092) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1092_36 : Segment (row1092.fastSlot terminal1092) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1092_40 : Segment (row1092.fastSlot terminal1092) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1092_44 : Segment (row1092.fastSlot terminal1092) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1092_48 : Segment (row1092.fastSlot terminal1092) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1092_52 : Segment (row1092.fastSlot terminal1092) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1092_56 : Segment (row1092.fastSlot terminal1092) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1092_60 : Segment (row1092.fastSlot terminal1092) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1092 : row1092.run terminal1092 = true :=
  row1092.run_of_fast_segment (by decide) terminal1092 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1092_0 part1092_4) (combine part1092_8 part1092_12)) (combine (combine part1092_16 part1092_20) (combine part1092_24 part1092_28))) (combine (combine (combine part1092_32 part1092_36) (combine part1092_40 part1092_44)) (combine (combine part1092_48 part1092_52) (combine part1092_56 part1092_60))))

end Levine.RankThreeLowCharts
