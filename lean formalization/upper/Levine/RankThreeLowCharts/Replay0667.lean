import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data37
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal667 (_ : Nat) (s : List Nat) := index667.lookupStars (RankThreeLowData.stars 667) s

theorem tags667 : row667.agrees = true := by kernel_check_true

private theorem part667_0 : Segment (row667.fastSlot terminal667) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part667_4 : Segment (row667.fastSlot terminal667) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part667_8 : Segment (row667.fastSlot terminal667) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part667_12 : Segment (row667.fastSlot terminal667) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part667_16 : Segment (row667.fastSlot terminal667) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part667_20 : Segment (row667.fastSlot terminal667) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part667_24 : Segment (row667.fastSlot terminal667) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part667_28 : Segment (row667.fastSlot terminal667) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part667_32 : Segment (row667.fastSlot terminal667) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part667_36 : Segment (row667.fastSlot terminal667) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part667_40 : Segment (row667.fastSlot terminal667) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part667_44 : Segment (row667.fastSlot terminal667) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part667_48 : Segment (row667.fastSlot terminal667) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part667_52 : Segment (row667.fastSlot terminal667) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part667_56 : Segment (row667.fastSlot terminal667) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part667_60 : Segment (row667.fastSlot terminal667) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay667 : row667.run terminal667 = true :=
  row667.run_of_fast_segment (by decide) terminal667 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part667_0 part667_4) (combine part667_8 part667_12)) (combine (combine part667_16 part667_20) (combine part667_24 part667_28))) (combine (combine (combine part667_32 part667_36) (combine part667_40 part667_44)) (combine (combine part667_48 part667_52) (combine part667_56 part667_60))))

end Levine.RankThreeLowCharts
