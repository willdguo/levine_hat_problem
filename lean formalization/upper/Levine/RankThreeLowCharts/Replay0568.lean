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

def terminal568 (_ : Nat) (s : List Nat) := index568.lookupStars (RankThreeLowData.stars 568) s

theorem tags568 : row568.agrees = true := by kernel_check_true

private theorem part568_0 : Segment (row568.fastSlot terminal568) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part568_4 : Segment (row568.fastSlot terminal568) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part568_8 : Segment (row568.fastSlot terminal568) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part568_12 : Segment (row568.fastSlot terminal568) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part568_16 : Segment (row568.fastSlot terminal568) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part568_20 : Segment (row568.fastSlot terminal568) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part568_24 : Segment (row568.fastSlot terminal568) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part568_28 : Segment (row568.fastSlot terminal568) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part568_32 : Segment (row568.fastSlot terminal568) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part568_36 : Segment (row568.fastSlot terminal568) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part568_40 : Segment (row568.fastSlot terminal568) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part568_44 : Segment (row568.fastSlot terminal568) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part568_48 : Segment (row568.fastSlot terminal568) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part568_52 : Segment (row568.fastSlot terminal568) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part568_56 : Segment (row568.fastSlot terminal568) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part568_60 : Segment (row568.fastSlot terminal568) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay568 : row568.run terminal568 = true :=
  row568.run_of_fast_segment (by decide) terminal568 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part568_0 part568_4) (combine part568_8 part568_12)) (combine (combine part568_16 part568_20) (combine part568_24 part568_28))) (combine (combine (combine part568_32 part568_36) (combine part568_40 part568_44)) (combine (combine part568_48 part568_52) (combine part568_56 part568_60))))

end Levine.RankThreeLowCharts
