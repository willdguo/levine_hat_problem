import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data09

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal132 (_ : Nat) (_ : List Nat) := false

theorem tags132 : row132.agrees = true := by kernel_check_true

private theorem part132_0 : Segment (row132.fastSlot terminal132) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part132_4 : Segment (row132.fastSlot terminal132) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part132_8 : Segment (row132.fastSlot terminal132) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part132_12 : Segment (row132.fastSlot terminal132) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part132_16 : Segment (row132.fastSlot terminal132) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part132_20 : Segment (row132.fastSlot terminal132) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part132_24 : Segment (row132.fastSlot terminal132) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part132_28 : Segment (row132.fastSlot terminal132) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part132_32 : Segment (row132.fastSlot terminal132) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part132_36 : Segment (row132.fastSlot terminal132) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part132_40 : Segment (row132.fastSlot terminal132) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part132_44 : Segment (row132.fastSlot terminal132) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part132_48 : Segment (row132.fastSlot terminal132) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part132_52 : Segment (row132.fastSlot terminal132) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part132_56 : Segment (row132.fastSlot terminal132) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part132_60 : Segment (row132.fastSlot terminal132) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay132 : row132.run terminal132 = true :=
  row132.run_of_fast_segment (by decide) terminal132 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part132_0 part132_4) (combine part132_8 part132_12)) (combine (combine part132_16 part132_20) (combine part132_24 part132_28))) (combine (combine (combine part132_32 part132_36) (combine part132_40 part132_44)) (combine (combine part132_48 part132_52) (combine part132_56 part132_60))))

end Levine.RankThreeLowCharts
