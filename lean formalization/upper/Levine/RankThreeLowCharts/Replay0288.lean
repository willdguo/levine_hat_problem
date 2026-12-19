import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data16

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal288 (_ : Nat) (_ : List Nat) := false

theorem tags288 : row288.agrees = true := by kernel_check_true

private theorem part288_0 : Segment (row288.fastSlot terminal288) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part288_4 : Segment (row288.fastSlot terminal288) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part288_8 : Segment (row288.fastSlot terminal288) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part288_12 : Segment (row288.fastSlot terminal288) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part288_16 : Segment (row288.fastSlot terminal288) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part288_20 : Segment (row288.fastSlot terminal288) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part288_24 : Segment (row288.fastSlot terminal288) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part288_28 : Segment (row288.fastSlot terminal288) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part288_32 : Segment (row288.fastSlot terminal288) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part288_36 : Segment (row288.fastSlot terminal288) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part288_40 : Segment (row288.fastSlot terminal288) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part288_44 : Segment (row288.fastSlot terminal288) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part288_48 : Segment (row288.fastSlot terminal288) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part288_52 : Segment (row288.fastSlot terminal288) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part288_56 : Segment (row288.fastSlot terminal288) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part288_60 : Segment (row288.fastSlot terminal288) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay288 : row288.run terminal288 = true :=
  row288.run_of_fast_segment (by decide) terminal288 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part288_0 part288_4) (combine part288_8 part288_12)) (combine (combine part288_16 part288_20) (combine part288_24 part288_28))) (combine (combine (combine part288_32 part288_36) (combine part288_40 part288_44)) (combine (combine part288_48 part288_52) (combine part288_56 part288_60))))

end Levine.RankThreeLowCharts
