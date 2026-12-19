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

def terminal1331 (_ : Nat) (s : List Nat) := index1331.lookupStars (RankThreeLowData.stars 1331) s

theorem tags1331 : row1331.agrees = true := by kernel_check_true

private theorem part1331_0 : Segment (row1331.fastSlot terminal1331) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1331_4 : Segment (row1331.fastSlot terminal1331) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1331_8 : Segment (row1331.fastSlot terminal1331) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1331_12 : Segment (row1331.fastSlot terminal1331) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1331_16 : Segment (row1331.fastSlot terminal1331) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1331_20 : Segment (row1331.fastSlot terminal1331) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1331_24 : Segment (row1331.fastSlot terminal1331) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1331_28 : Segment (row1331.fastSlot terminal1331) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1331_32 : Segment (row1331.fastSlot terminal1331) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1331_36 : Segment (row1331.fastSlot terminal1331) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1331_40 : Segment (row1331.fastSlot terminal1331) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1331_44 : Segment (row1331.fastSlot terminal1331) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1331_48 : Segment (row1331.fastSlot terminal1331) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1331_52 : Segment (row1331.fastSlot terminal1331) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1331_56 : Segment (row1331.fastSlot terminal1331) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1331_60 : Segment (row1331.fastSlot terminal1331) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1331 : row1331.run terminal1331 = true :=
  row1331.run_of_fast_segment (by decide) terminal1331 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1331_0 part1331_4) (combine part1331_8 part1331_12)) (combine (combine part1331_16 part1331_20) (combine part1331_24 part1331_28))) (combine (combine (combine part1331_32 part1331_36) (combine part1331_40 part1331_44)) (combine (combine part1331_48 part1331_52) (combine part1331_56 part1331_60))))

end Levine.RankThreeLowCharts
