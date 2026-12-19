import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data10
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal143 (_ : Nat) (s : List Nat) := index143.lookupStars (RankThreeLowData.stars 143) s

theorem tags143 : row143.agrees = true := by kernel_check_true

private theorem part143_0 : Segment (row143.fastSlot terminal143) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part143_4 : Segment (row143.fastSlot terminal143) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part143_8 : Segment (row143.fastSlot terminal143) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part143_12 : Segment (row143.fastSlot terminal143) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part143_16 : Segment (row143.fastSlot terminal143) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part143_20 : Segment (row143.fastSlot terminal143) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part143_24 : Segment (row143.fastSlot terminal143) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part143_28 : Segment (row143.fastSlot terminal143) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part143_32 : Segment (row143.fastSlot terminal143) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part143_36 : Segment (row143.fastSlot terminal143) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part143_40 : Segment (row143.fastSlot terminal143) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part143_44 : Segment (row143.fastSlot terminal143) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part143_48 : Segment (row143.fastSlot terminal143) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part143_52 : Segment (row143.fastSlot terminal143) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part143_56 : Segment (row143.fastSlot terminal143) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part143_60 : Segment (row143.fastSlot terminal143) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay143 : row143.run terminal143 = true :=
  row143.run_of_fast_segment (by decide) terminal143 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part143_0 part143_4) (combine part143_8 part143_12)) (combine (combine part143_16 part143_20) (combine part143_24 part143_28))) (combine (combine (combine part143_32 part143_36) (combine part143_40 part143_44)) (combine (combine part143_48 part143_52) (combine part143_56 part143_60))))

end Levine.RankThreeLowCharts
