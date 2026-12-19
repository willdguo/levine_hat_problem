import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data22

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal378 (_ : Nat) (_ : List Nat) := false

theorem tags378 : row378.agrees = true := by kernel_check_true

private theorem part378_0 : Segment (row378.fastSlot terminal378) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part378_4 : Segment (row378.fastSlot terminal378) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part378_8 : Segment (row378.fastSlot terminal378) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part378_12 : Segment (row378.fastSlot terminal378) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part378_16 : Segment (row378.fastSlot terminal378) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part378_20 : Segment (row378.fastSlot terminal378) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part378_24 : Segment (row378.fastSlot terminal378) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part378_28 : Segment (row378.fastSlot terminal378) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part378_32 : Segment (row378.fastSlot terminal378) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part378_36 : Segment (row378.fastSlot terminal378) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part378_40 : Segment (row378.fastSlot terminal378) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part378_44 : Segment (row378.fastSlot terminal378) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part378_48 : Segment (row378.fastSlot terminal378) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part378_52 : Segment (row378.fastSlot terminal378) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part378_56 : Segment (row378.fastSlot terminal378) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part378_60 : Segment (row378.fastSlot terminal378) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay378 : row378.run terminal378 = true :=
  row378.run_of_fast_segment (by decide) terminal378 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part378_0 part378_4) (combine part378_8 part378_12)) (combine (combine part378_16 part378_20) (combine part378_24 part378_28))) (combine (combine (combine part378_32 part378_36) (combine part378_40 part378_44)) (combine (combine part378_48 part378_52) (combine part378_56 part378_60))))

end Levine.RankThreeLowCharts
