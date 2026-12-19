import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data15

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal272 (_ : Nat) (_ : List Nat) := false

theorem tags272 : row272.agrees = true := by kernel_check_true

private theorem part272_0 : Segment (row272.fastSlot terminal272) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part272_4 : Segment (row272.fastSlot terminal272) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part272_8 : Segment (row272.fastSlot terminal272) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part272_12 : Segment (row272.fastSlot terminal272) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part272_16 : Segment (row272.fastSlot terminal272) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part272_20 : Segment (row272.fastSlot terminal272) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part272_24 : Segment (row272.fastSlot terminal272) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part272_28 : Segment (row272.fastSlot terminal272) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part272_32 : Segment (row272.fastSlot terminal272) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part272_36 : Segment (row272.fastSlot terminal272) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part272_40 : Segment (row272.fastSlot terminal272) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part272_44 : Segment (row272.fastSlot terminal272) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part272_48 : Segment (row272.fastSlot terminal272) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part272_52 : Segment (row272.fastSlot terminal272) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part272_56 : Segment (row272.fastSlot terminal272) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part272_60 : Segment (row272.fastSlot terminal272) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay272 : row272.run terminal272 = true :=
  row272.run_of_fast_segment (by decide) terminal272 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part272_0 part272_4) (combine part272_8 part272_12)) (combine (combine part272_16 part272_20) (combine part272_24 part272_28))) (combine (combine (combine part272_32 part272_36) (combine part272_40 part272_44)) (combine (combine part272_48 part272_52) (combine part272_56 part272_60))))

end Levine.RankThreeLowCharts
