import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data23
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal394 (_ : Nat) (s : List Nat) := index394.lookupStars (RankThreeLowData.stars 394) s

theorem tags394 : row394.agrees = true := by kernel_check_true

private theorem part394_0 : Segment (row394.fastSlot terminal394) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part394_4 : Segment (row394.fastSlot terminal394) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part394_8 : Segment (row394.fastSlot terminal394) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part394_12 : Segment (row394.fastSlot terminal394) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part394_16 : Segment (row394.fastSlot terminal394) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part394_20 : Segment (row394.fastSlot terminal394) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part394_24 : Segment (row394.fastSlot terminal394) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part394_28 : Segment (row394.fastSlot terminal394) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part394_32 : Segment (row394.fastSlot terminal394) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part394_36 : Segment (row394.fastSlot terminal394) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part394_40 : Segment (row394.fastSlot terminal394) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part394_44 : Segment (row394.fastSlot terminal394) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part394_48 : Segment (row394.fastSlot terminal394) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part394_52 : Segment (row394.fastSlot terminal394) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part394_56 : Segment (row394.fastSlot terminal394) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part394_60 : Segment (row394.fastSlot terminal394) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay394 : row394.run terminal394 = true :=
  row394.run_of_fast_segment (by decide) terminal394 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part394_0 part394_4) (combine part394_8 part394_12)) (combine (combine part394_16 part394_20) (combine part394_24 part394_28))) (combine (combine (combine part394_32 part394_36) (combine part394_40 part394_44)) (combine (combine part394_48 part394_52) (combine part394_56 part394_60))))

end Levine.RankThreeLowCharts
