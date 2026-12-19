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

def terminal1082 (_ : Nat) (s : List Nat) := index1082.lookupStars (RankThreeLowData.stars 1082) s

theorem tags1082 : row1082.agrees = true := by kernel_check_true

private theorem part1082_0 : Segment (row1082.fastSlot terminal1082) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1082_4 : Segment (row1082.fastSlot terminal1082) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1082_8 : Segment (row1082.fastSlot terminal1082) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1082_12 : Segment (row1082.fastSlot terminal1082) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1082_16 : Segment (row1082.fastSlot terminal1082) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1082_20 : Segment (row1082.fastSlot terminal1082) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1082_24 : Segment (row1082.fastSlot terminal1082) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1082_28 : Segment (row1082.fastSlot terminal1082) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1082_32 : Segment (row1082.fastSlot terminal1082) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1082_36 : Segment (row1082.fastSlot terminal1082) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1082_40 : Segment (row1082.fastSlot terminal1082) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1082_44 : Segment (row1082.fastSlot terminal1082) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1082_48 : Segment (row1082.fastSlot terminal1082) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1082_52 : Segment (row1082.fastSlot terminal1082) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1082_56 : Segment (row1082.fastSlot terminal1082) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1082_60 : Segment (row1082.fastSlot terminal1082) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1082 : row1082.run terminal1082 = true :=
  row1082.run_of_fast_segment (by decide) terminal1082 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1082_0 part1082_4) (combine part1082_8 part1082_12)) (combine (combine part1082_16 part1082_20) (combine part1082_24 part1082_28))) (combine (combine (combine part1082_32 part1082_36) (combine part1082_40 part1082_44)) (combine (combine part1082_48 part1082_52) (combine part1082_56 part1082_60))))

end Levine.RankThreeLowCharts
