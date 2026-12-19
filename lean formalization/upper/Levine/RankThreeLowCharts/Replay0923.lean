import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data43

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal923 (_ : Nat) (_ : List Nat) := false

theorem tags923 : row923.agrees = true := by kernel_check_true

private theorem part923_0 : Segment (row923.fastSlot terminal923) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part923_4 : Segment (row923.fastSlot terminal923) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part923_8 : Segment (row923.fastSlot terminal923) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part923_12 : Segment (row923.fastSlot terminal923) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part923_16 : Segment (row923.fastSlot terminal923) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part923_20 : Segment (row923.fastSlot terminal923) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part923_24 : Segment (row923.fastSlot terminal923) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part923_28 : Segment (row923.fastSlot terminal923) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part923_32 : Segment (row923.fastSlot terminal923) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part923_36 : Segment (row923.fastSlot terminal923) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part923_40 : Segment (row923.fastSlot terminal923) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part923_44 : Segment (row923.fastSlot terminal923) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part923_48 : Segment (row923.fastSlot terminal923) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part923_52 : Segment (row923.fastSlot terminal923) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part923_56 : Segment (row923.fastSlot terminal923) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part923_60 : Segment (row923.fastSlot terminal923) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay923 : row923.run terminal923 = true :=
  row923.run_of_fast_segment (by decide) terminal923 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part923_0 part923_4) (combine part923_8 part923_12)) (combine (combine part923_16 part923_20) (combine part923_24 part923_28))) (combine (combine (combine part923_32 part923_36) (combine part923_40 part923_44)) (combine (combine part923_48 part923_52) (combine part923_56 part923_60))))

end Levine.RankThreeLowCharts
