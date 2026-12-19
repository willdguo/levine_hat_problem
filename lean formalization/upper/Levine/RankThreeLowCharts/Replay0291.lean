import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data16

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal291 (_ : Nat) (_ : List Nat) := false

theorem tags291 : row291.agrees = true := by kernel_check_true

private theorem part291_0 : Segment (row291.fastSlot terminal291) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part291_4 : Segment (row291.fastSlot terminal291) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part291_8 : Segment (row291.fastSlot terminal291) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part291_12 : Segment (row291.fastSlot terminal291) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part291_16 : Segment (row291.fastSlot terminal291) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part291_20 : Segment (row291.fastSlot terminal291) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part291_24 : Segment (row291.fastSlot terminal291) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part291_28 : Segment (row291.fastSlot terminal291) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part291_32 : Segment (row291.fastSlot terminal291) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part291_36 : Segment (row291.fastSlot terminal291) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part291_40 : Segment (row291.fastSlot terminal291) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part291_44 : Segment (row291.fastSlot terminal291) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part291_48 : Segment (row291.fastSlot terminal291) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part291_52 : Segment (row291.fastSlot terminal291) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part291_56 : Segment (row291.fastSlot terminal291) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part291_60 : Segment (row291.fastSlot terminal291) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay291 : row291.run terminal291 = true :=
  row291.run_of_fast_segment (by decide) terminal291 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part291_0 part291_4) (combine part291_8 part291_12)) (combine (combine part291_16 part291_20) (combine part291_24 part291_28))) (combine (combine (combine part291_32 part291_36) (combine part291_40 part291_44)) (combine (combine part291_48 part291_52) (combine part291_56 part291_60))))

end Levine.RankThreeLowCharts
