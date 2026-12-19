import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data21
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal365 (_ : Nat) (s : List Nat) := index365.lookupStars (RankThreeLowData.stars 365) s

theorem tags365 : row365.agrees = true := by kernel_check_true

private theorem part365_0 : Segment (row365.fastSlot terminal365) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part365_4 : Segment (row365.fastSlot terminal365) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part365_8 : Segment (row365.fastSlot terminal365) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part365_12 : Segment (row365.fastSlot terminal365) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part365_16 : Segment (row365.fastSlot terminal365) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part365_20 : Segment (row365.fastSlot terminal365) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part365_24 : Segment (row365.fastSlot terminal365) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part365_28 : Segment (row365.fastSlot terminal365) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part365_32 : Segment (row365.fastSlot terminal365) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part365_36 : Segment (row365.fastSlot terminal365) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part365_40 : Segment (row365.fastSlot terminal365) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part365_44 : Segment (row365.fastSlot terminal365) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part365_48 : Segment (row365.fastSlot terminal365) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part365_52 : Segment (row365.fastSlot terminal365) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part365_56 : Segment (row365.fastSlot terminal365) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part365_60 : Segment (row365.fastSlot terminal365) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay365 : row365.run terminal365 = true :=
  row365.run_of_fast_segment (by decide) terminal365 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part365_0 part365_4) (combine part365_8 part365_12)) (combine (combine part365_16 part365_20) (combine part365_24 part365_28))) (combine (combine (combine part365_32 part365_36) (combine part365_40 part365_44)) (combine (combine part365_48 part365_52) (combine part365_56 part365_60))))

end Levine.RankThreeLowCharts
