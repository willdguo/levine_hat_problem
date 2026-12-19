import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data36

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal638 (_ : Nat) (_ : List Nat) := false

theorem tags638 : row638.agrees = true := by kernel_check_true

private theorem part638_0 : Segment (row638.fastSlot terminal638) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part638_4 : Segment (row638.fastSlot terminal638) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part638_8 : Segment (row638.fastSlot terminal638) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part638_12 : Segment (row638.fastSlot terminal638) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part638_16 : Segment (row638.fastSlot terminal638) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part638_20 : Segment (row638.fastSlot terminal638) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part638_24 : Segment (row638.fastSlot terminal638) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part638_28 : Segment (row638.fastSlot terminal638) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part638_32 : Segment (row638.fastSlot terminal638) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part638_36 : Segment (row638.fastSlot terminal638) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part638_40 : Segment (row638.fastSlot terminal638) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part638_44 : Segment (row638.fastSlot terminal638) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part638_48 : Segment (row638.fastSlot terminal638) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part638_52 : Segment (row638.fastSlot terminal638) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part638_56 : Segment (row638.fastSlot terminal638) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part638_60 : Segment (row638.fastSlot terminal638) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay638 : row638.run terminal638 = true :=
  row638.run_of_fast_segment (by decide) terminal638 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part638_0 part638_4) (combine part638_8 part638_12)) (combine (combine part638_16 part638_20) (combine part638_24 part638_28))) (combine (combine (combine part638_32 part638_36) (combine part638_40 part638_44)) (combine (combine part638_48 part638_52) (combine part638_56 part638_60))))

end Levine.RankThreeLowCharts
