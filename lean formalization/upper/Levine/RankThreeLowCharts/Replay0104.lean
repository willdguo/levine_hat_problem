import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data07

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal104 (_ : Nat) (_ : List Nat) := false

theorem tags104 : row104.agrees = true := by kernel_check_true

private theorem part104_0 : Segment (row104.fastSlot terminal104) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part104_4 : Segment (row104.fastSlot terminal104) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part104_8 : Segment (row104.fastSlot terminal104) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part104_12 : Segment (row104.fastSlot terminal104) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part104_16 : Segment (row104.fastSlot terminal104) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part104_20 : Segment (row104.fastSlot terminal104) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part104_24 : Segment (row104.fastSlot terminal104) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part104_28 : Segment (row104.fastSlot terminal104) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part104_32 : Segment (row104.fastSlot terminal104) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part104_36 : Segment (row104.fastSlot terminal104) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part104_40 : Segment (row104.fastSlot terminal104) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part104_44 : Segment (row104.fastSlot terminal104) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part104_48 : Segment (row104.fastSlot terminal104) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part104_52 : Segment (row104.fastSlot terminal104) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part104_56 : Segment (row104.fastSlot terminal104) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part104_60 : Segment (row104.fastSlot terminal104) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay104 : row104.run terminal104 = true :=
  row104.run_of_fast_segment (by decide) terminal104 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part104_0 part104_4) (combine part104_8 part104_12)) (combine (combine part104_16 part104_20) (combine part104_24 part104_28))) (combine (combine (combine part104_32 part104_36) (combine part104_40 part104_44)) (combine (combine part104_48 part104_52) (combine part104_56 part104_60))))

end Levine.RankThreeLowCharts
