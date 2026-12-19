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

def terminal1385 (_ : Nat) (s : List Nat) := index1385.lookupStars (RankThreeLowData.stars 1385) s

theorem tags1385 : row1385.agrees = true := by kernel_check_true

private theorem part1385_0 : Segment (row1385.fastSlot terminal1385) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1385_4 : Segment (row1385.fastSlot terminal1385) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1385_8 : Segment (row1385.fastSlot terminal1385) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1385_12 : Segment (row1385.fastSlot terminal1385) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1385_16 : Segment (row1385.fastSlot terminal1385) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1385_20 : Segment (row1385.fastSlot terminal1385) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1385_24 : Segment (row1385.fastSlot terminal1385) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1385_28 : Segment (row1385.fastSlot terminal1385) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1385_32 : Segment (row1385.fastSlot terminal1385) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1385_36 : Segment (row1385.fastSlot terminal1385) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1385_40 : Segment (row1385.fastSlot terminal1385) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1385_44 : Segment (row1385.fastSlot terminal1385) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1385_48 : Segment (row1385.fastSlot terminal1385) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1385_52 : Segment (row1385.fastSlot terminal1385) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1385_56 : Segment (row1385.fastSlot terminal1385) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1385_60 : Segment (row1385.fastSlot terminal1385) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1385 : row1385.run terminal1385 = true :=
  row1385.run_of_fast_segment (by decide) terminal1385 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1385_0 part1385_4) (combine part1385_8 part1385_12)) (combine (combine part1385_16 part1385_20) (combine part1385_24 part1385_28))) (combine (combine (combine part1385_32 part1385_36) (combine part1385_40 part1385_44)) (combine (combine part1385_48 part1385_52) (combine part1385_56 part1385_60))))

end Levine.RankThreeLowCharts
