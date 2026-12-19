import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data02

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal38 (_ : Nat) (_ : List Nat) := false

theorem tags38 : row38.agrees = true := by kernel_check_true

private theorem part38_0 : Segment (row38.fastSlot terminal38) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part38_4 : Segment (row38.fastSlot terminal38) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part38_8 : Segment (row38.fastSlot terminal38) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part38_12 : Segment (row38.fastSlot terminal38) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part38_16 : Segment (row38.fastSlot terminal38) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part38_20 : Segment (row38.fastSlot terminal38) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part38_24 : Segment (row38.fastSlot terminal38) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part38_28 : Segment (row38.fastSlot terminal38) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part38_32 : Segment (row38.fastSlot terminal38) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part38_36 : Segment (row38.fastSlot terminal38) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part38_40 : Segment (row38.fastSlot terminal38) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part38_44 : Segment (row38.fastSlot terminal38) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part38_48 : Segment (row38.fastSlot terminal38) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part38_52 : Segment (row38.fastSlot terminal38) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part38_56 : Segment (row38.fastSlot terminal38) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part38_60 : Segment (row38.fastSlot terminal38) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay38 : row38.run terminal38 = true :=
  row38.run_of_fast_segment (by decide) terminal38 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part38_0 part38_4) (combine part38_8 part38_12)) (combine (combine part38_16 part38_20) (combine part38_24 part38_28))) (combine (combine (combine part38_32 part38_36) (combine part38_40 part38_44)) (combine (combine part38_48 part38_52) (combine part38_56 part38_60))))

end Levine.RankThreeLowCharts
