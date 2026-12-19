import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data19
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal331 (_ : Nat) (s : List Nat) := index331.lookupStars (RankThreeLowData.stars 331) s

theorem tags331 : row331.agrees = true := by kernel_check_true

private theorem part331_0 : Segment (row331.fastSlot terminal331) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part331_4 : Segment (row331.fastSlot terminal331) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part331_8 : Segment (row331.fastSlot terminal331) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part331_12 : Segment (row331.fastSlot terminal331) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part331_16 : Segment (row331.fastSlot terminal331) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part331_20 : Segment (row331.fastSlot terminal331) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part331_24 : Segment (row331.fastSlot terminal331) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part331_28 : Segment (row331.fastSlot terminal331) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part331_32 : Segment (row331.fastSlot terminal331) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part331_36 : Segment (row331.fastSlot terminal331) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part331_40 : Segment (row331.fastSlot terminal331) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part331_44 : Segment (row331.fastSlot terminal331) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part331_48 : Segment (row331.fastSlot terminal331) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part331_52 : Segment (row331.fastSlot terminal331) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part331_56 : Segment (row331.fastSlot terminal331) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part331_60 : Segment (row331.fastSlot terminal331) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay331 : row331.run terminal331 = true :=
  row331.run_of_fast_segment (by decide) terminal331 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part331_0 part331_4) (combine part331_8 part331_12)) (combine (combine part331_16 part331_20) (combine part331_24 part331_28))) (combine (combine (combine part331_32 part331_36) (combine part331_40 part331_44)) (combine (combine part331_48 part331_52) (combine part331_56 part331_60))))

end Levine.RankThreeLowCharts
