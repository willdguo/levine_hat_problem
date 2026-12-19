import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data33
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal575 (_ : Nat) (s : List Nat) := index575.lookupStars (RankThreeLowData.stars 575) s

theorem tags575 : row575.agrees = true := by kernel_check_true

private theorem part575_0 : Segment (row575.fastSlot terminal575) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part575_4 : Segment (row575.fastSlot terminal575) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part575_8 : Segment (row575.fastSlot terminal575) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part575_12 : Segment (row575.fastSlot terminal575) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part575_16 : Segment (row575.fastSlot terminal575) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part575_20 : Segment (row575.fastSlot terminal575) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part575_24 : Segment (row575.fastSlot terminal575) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part575_28 : Segment (row575.fastSlot terminal575) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part575_32 : Segment (row575.fastSlot terminal575) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part575_36 : Segment (row575.fastSlot terminal575) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part575_40 : Segment (row575.fastSlot terminal575) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part575_44 : Segment (row575.fastSlot terminal575) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part575_48 : Segment (row575.fastSlot terminal575) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part575_52 : Segment (row575.fastSlot terminal575) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part575_56 : Segment (row575.fastSlot terminal575) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part575_60 : Segment (row575.fastSlot terminal575) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay575 : row575.run terminal575 = true :=
  row575.run_of_fast_segment (by decide) terminal575 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part575_0 part575_4) (combine part575_8 part575_12)) (combine (combine part575_16 part575_20) (combine part575_24 part575_28))) (combine (combine (combine part575_32 part575_36) (combine part575_40 part575_44)) (combine (combine part575_48 part575_52) (combine part575_56 part575_60))))

end Levine.RankThreeLowCharts
