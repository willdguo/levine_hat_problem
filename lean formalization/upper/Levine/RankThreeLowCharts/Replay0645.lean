import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data36
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal645 (_ : Nat) (s : List Nat) := index645.lookupStars (RankThreeLowData.stars 645) s

theorem tags645 : row645.agrees = true := by kernel_check_true

private theorem part645_0 : Segment (row645.fastSlot terminal645) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part645_4 : Segment (row645.fastSlot terminal645) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part645_8 : Segment (row645.fastSlot terminal645) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part645_12 : Segment (row645.fastSlot terminal645) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part645_16 : Segment (row645.fastSlot terminal645) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part645_20 : Segment (row645.fastSlot terminal645) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part645_24 : Segment (row645.fastSlot terminal645) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part645_28 : Segment (row645.fastSlot terminal645) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part645_32 : Segment (row645.fastSlot terminal645) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part645_36 : Segment (row645.fastSlot terminal645) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part645_40 : Segment (row645.fastSlot terminal645) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part645_44 : Segment (row645.fastSlot terminal645) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part645_48 : Segment (row645.fastSlot terminal645) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part645_52 : Segment (row645.fastSlot terminal645) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part645_56 : Segment (row645.fastSlot terminal645) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part645_60 : Segment (row645.fastSlot terminal645) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay645 : row645.run terminal645 = true :=
  row645.run_of_fast_segment (by decide) terminal645 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part645_0 part645_4) (combine part645_8 part645_12)) (combine (combine part645_16 part645_20) (combine part645_24 part645_28))) (combine (combine (combine part645_32 part645_36) (combine part645_40 part645_44)) (combine (combine part645_48 part645_52) (combine part645_56 part645_60))))

end Levine.RankThreeLowCharts
