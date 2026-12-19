import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data07

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal109 (_ : Nat) (_ : List Nat) := false

theorem tags109 : row109.agrees = true := by kernel_check_true

private theorem part109_0 : Segment (row109.fastSlot terminal109) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part109_4 : Segment (row109.fastSlot terminal109) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part109_8 : Segment (row109.fastSlot terminal109) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part109_12 : Segment (row109.fastSlot terminal109) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part109_16 : Segment (row109.fastSlot terminal109) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part109_20 : Segment (row109.fastSlot terminal109) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part109_24 : Segment (row109.fastSlot terminal109) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part109_28 : Segment (row109.fastSlot terminal109) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part109_32 : Segment (row109.fastSlot terminal109) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part109_36 : Segment (row109.fastSlot terminal109) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part109_40 : Segment (row109.fastSlot terminal109) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part109_44 : Segment (row109.fastSlot terminal109) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part109_48 : Segment (row109.fastSlot terminal109) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part109_52 : Segment (row109.fastSlot terminal109) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part109_56 : Segment (row109.fastSlot terminal109) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part109_60 : Segment (row109.fastSlot terminal109) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay109 : row109.run terminal109 = true :=
  row109.run_of_fast_segment (by decide) terminal109 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part109_0 part109_4) (combine part109_8 part109_12)) (combine (combine part109_16 part109_20) (combine part109_24 part109_28))) (combine (combine (combine part109_32 part109_36) (combine part109_40 part109_44)) (combine (combine part109_48 part109_52) (combine part109_56 part109_60))))

end Levine.RankThreeLowCharts
