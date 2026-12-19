import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data13

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal247 (_ : Nat) (_ : List Nat) := false

theorem tags247 : row247.agrees = true := by kernel_check_true

private theorem part247_0 : Segment (row247.fastSlot terminal247) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part247_4 : Segment (row247.fastSlot terminal247) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part247_8 : Segment (row247.fastSlot terminal247) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part247_12 : Segment (row247.fastSlot terminal247) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part247_16 : Segment (row247.fastSlot terminal247) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part247_20 : Segment (row247.fastSlot terminal247) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part247_24 : Segment (row247.fastSlot terminal247) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part247_28 : Segment (row247.fastSlot terminal247) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part247_32 : Segment (row247.fastSlot terminal247) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part247_36 : Segment (row247.fastSlot terminal247) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part247_40 : Segment (row247.fastSlot terminal247) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part247_44 : Segment (row247.fastSlot terminal247) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part247_48 : Segment (row247.fastSlot terminal247) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part247_52 : Segment (row247.fastSlot terminal247) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part247_56 : Segment (row247.fastSlot terminal247) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part247_60 : Segment (row247.fastSlot terminal247) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay247 : row247.run terminal247 = true :=
  row247.run_of_fast_segment (by decide) terminal247 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part247_0 part247_4) (combine part247_8 part247_12)) (combine (combine part247_16 part247_20) (combine part247_24 part247_28))) (combine (combine (combine part247_32 part247_36) (combine part247_40 part247_44)) (combine (combine part247_48 part247_52) (combine part247_56 part247_60))))

end Levine.RankThreeLowCharts
