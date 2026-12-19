import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data44
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal978 (_ : Nat) (s : List Nat) := index978.lookupStars (RankThreeLowData.stars 978) s

theorem tags978 : row978.agrees = true := by kernel_check_true

private theorem part978_0 : Segment (row978.fastSlot terminal978) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part978_4 : Segment (row978.fastSlot terminal978) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part978_8 : Segment (row978.fastSlot terminal978) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part978_12 : Segment (row978.fastSlot terminal978) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part978_16 : Segment (row978.fastSlot terminal978) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part978_20 : Segment (row978.fastSlot terminal978) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part978_24 : Segment (row978.fastSlot terminal978) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part978_28 : Segment (row978.fastSlot terminal978) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part978_32 : Segment (row978.fastSlot terminal978) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part978_36 : Segment (row978.fastSlot terminal978) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part978_40 : Segment (row978.fastSlot terminal978) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part978_44 : Segment (row978.fastSlot terminal978) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part978_48 : Segment (row978.fastSlot terminal978) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part978_52 : Segment (row978.fastSlot terminal978) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part978_56 : Segment (row978.fastSlot terminal978) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part978_60 : Segment (row978.fastSlot terminal978) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay978 : row978.run terminal978 = true :=
  row978.run_of_fast_segment (by decide) terminal978 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part978_0 part978_4) (combine part978_8 part978_12)) (combine (combine part978_16 part978_20) (combine part978_24 part978_28))) (combine (combine (combine part978_32 part978_36) (combine part978_40 part978_44)) (combine (combine part978_48 part978_52) (combine part978_56 part978_60))))

end Levine.RankThreeLowCharts
