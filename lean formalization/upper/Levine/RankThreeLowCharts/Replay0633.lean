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

def terminal633 (_ : Nat) (s : List Nat) := index633.lookupStars (RankThreeLowData.stars 633) s

theorem tags633 : row633.agrees = true := by kernel_check_true

private theorem part633_0 : Segment (row633.fastSlot terminal633) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part633_4 : Segment (row633.fastSlot terminal633) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part633_8 : Segment (row633.fastSlot terminal633) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part633_12 : Segment (row633.fastSlot terminal633) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part633_16 : Segment (row633.fastSlot terminal633) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part633_20 : Segment (row633.fastSlot terminal633) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part633_24 : Segment (row633.fastSlot terminal633) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part633_28 : Segment (row633.fastSlot terminal633) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part633_32 : Segment (row633.fastSlot terminal633) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part633_36 : Segment (row633.fastSlot terminal633) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part633_40 : Segment (row633.fastSlot terminal633) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part633_44 : Segment (row633.fastSlot terminal633) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part633_48 : Segment (row633.fastSlot terminal633) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part633_52 : Segment (row633.fastSlot terminal633) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part633_56 : Segment (row633.fastSlot terminal633) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part633_60 : Segment (row633.fastSlot terminal633) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay633 : row633.run terminal633 = true :=
  row633.run_of_fast_segment (by decide) terminal633 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part633_0 part633_4) (combine part633_8 part633_12)) (combine (combine part633_16 part633_20) (combine part633_24 part633_28))) (combine (combine (combine part633_32 part633_36) (combine part633_40 part633_44)) (combine (combine part633_48 part633_52) (combine part633_56 part633_60))))

end Levine.RankThreeLowCharts
