import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data05
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal75 (_ : Nat) (s : List Nat) := index75.lookupStars (RankThreeLowData.stars 75) s

theorem tags75 : row75.agrees = true := by kernel_check_true

private theorem part75_0 : Segment (row75.fastSlot terminal75) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part75_4 : Segment (row75.fastSlot terminal75) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part75_8 : Segment (row75.fastSlot terminal75) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part75_12 : Segment (row75.fastSlot terminal75) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part75_16 : Segment (row75.fastSlot terminal75) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part75_20 : Segment (row75.fastSlot terminal75) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part75_24 : Segment (row75.fastSlot terminal75) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part75_28 : Segment (row75.fastSlot terminal75) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part75_32 : Segment (row75.fastSlot terminal75) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part75_36 : Segment (row75.fastSlot terminal75) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part75_40 : Segment (row75.fastSlot terminal75) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part75_44 : Segment (row75.fastSlot terminal75) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part75_48 : Segment (row75.fastSlot terminal75) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part75_52 : Segment (row75.fastSlot terminal75) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part75_56 : Segment (row75.fastSlot terminal75) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part75_60 : Segment (row75.fastSlot terminal75) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay75 : row75.run terminal75 = true :=
  row75.run_of_fast_segment (by decide) terminal75 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part75_0 part75_4) (combine part75_8 part75_12)) (combine (combine part75_16 part75_20) (combine part75_24 part75_28))) (combine (combine (combine part75_32 part75_36) (combine part75_40 part75_44)) (combine (combine part75_48 part75_52) (combine part75_56 part75_60))))

end Levine.RankThreeLowCharts
