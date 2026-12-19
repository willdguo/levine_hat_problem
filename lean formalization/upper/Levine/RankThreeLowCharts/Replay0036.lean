import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data02

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal36 (_ : Nat) (_ : List Nat) := false

theorem tags36 : row36.agrees = true := by kernel_check_true

private theorem part36_0 : Segment (row36.fastSlot terminal36) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part36_4 : Segment (row36.fastSlot terminal36) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part36_8 : Segment (row36.fastSlot terminal36) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part36_12 : Segment (row36.fastSlot terminal36) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part36_16 : Segment (row36.fastSlot terminal36) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part36_20 : Segment (row36.fastSlot terminal36) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part36_24 : Segment (row36.fastSlot terminal36) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part36_28 : Segment (row36.fastSlot terminal36) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part36_32 : Segment (row36.fastSlot terminal36) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part36_36 : Segment (row36.fastSlot terminal36) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part36_40 : Segment (row36.fastSlot terminal36) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part36_44 : Segment (row36.fastSlot terminal36) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part36_48 : Segment (row36.fastSlot terminal36) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part36_52 : Segment (row36.fastSlot terminal36) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part36_56 : Segment (row36.fastSlot terminal36) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part36_60 : Segment (row36.fastSlot terminal36) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay36 : row36.run terminal36 = true :=
  row36.run_of_fast_segment (by decide) terminal36 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part36_0 part36_4) (combine part36_8 part36_12)) (combine (combine part36_16 part36_20) (combine part36_24 part36_28))) (combine (combine (combine part36_32 part36_36) (combine part36_40 part36_44)) (combine (combine part36_48 part36_52) (combine part36_56 part36_60))))

end Levine.RankThreeLowCharts
