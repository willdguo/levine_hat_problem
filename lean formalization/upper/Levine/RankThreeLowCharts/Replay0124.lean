import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data08

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal124 (_ : Nat) (_ : List Nat) := false

theorem tags124 : row124.agrees = true := by kernel_check_true

private theorem part124_0 : Segment (row124.fastSlot terminal124) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part124_4 : Segment (row124.fastSlot terminal124) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part124_8 : Segment (row124.fastSlot terminal124) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part124_12 : Segment (row124.fastSlot terminal124) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part124_16 : Segment (row124.fastSlot terminal124) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part124_20 : Segment (row124.fastSlot terminal124) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part124_24 : Segment (row124.fastSlot terminal124) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part124_28 : Segment (row124.fastSlot terminal124) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part124_32 : Segment (row124.fastSlot terminal124) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part124_36 : Segment (row124.fastSlot terminal124) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part124_40 : Segment (row124.fastSlot terminal124) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part124_44 : Segment (row124.fastSlot terminal124) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part124_48 : Segment (row124.fastSlot terminal124) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part124_52 : Segment (row124.fastSlot terminal124) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part124_56 : Segment (row124.fastSlot terminal124) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part124_60 : Segment (row124.fastSlot terminal124) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay124 : row124.run terminal124 = true :=
  row124.run_of_fast_segment (by decide) terminal124 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part124_0 part124_4) (combine part124_8 part124_12)) (combine (combine part124_16 part124_20) (combine part124_24 part124_28))) (combine (combine (combine part124_32 part124_36) (combine part124_40 part124_44)) (combine (combine part124_48 part124_52) (combine part124_56 part124_60))))

end Levine.RankThreeLowCharts
