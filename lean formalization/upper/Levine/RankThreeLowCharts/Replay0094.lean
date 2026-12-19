import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data06

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal94 (_ : Nat) (_ : List Nat) := false

theorem tags94 : row94.agrees = true := by kernel_check_true

private theorem part94_0 : Segment (row94.fastSlot terminal94) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part94_4 : Segment (row94.fastSlot terminal94) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part94_8 : Segment (row94.fastSlot terminal94) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part94_12 : Segment (row94.fastSlot terminal94) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part94_16 : Segment (row94.fastSlot terminal94) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part94_20 : Segment (row94.fastSlot terminal94) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part94_24 : Segment (row94.fastSlot terminal94) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part94_28 : Segment (row94.fastSlot terminal94) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part94_32 : Segment (row94.fastSlot terminal94) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part94_36 : Segment (row94.fastSlot terminal94) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part94_40 : Segment (row94.fastSlot terminal94) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part94_44 : Segment (row94.fastSlot terminal94) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part94_48 : Segment (row94.fastSlot terminal94) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part94_52 : Segment (row94.fastSlot terminal94) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part94_56 : Segment (row94.fastSlot terminal94) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part94_60 : Segment (row94.fastSlot terminal94) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay94 : row94.run terminal94 = true :=
  row94.run_of_fast_segment (by decide) terminal94 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part94_0 part94_4) (combine part94_8 part94_12)) (combine (combine part94_16 part94_20) (combine part94_24 part94_28))) (combine (combine (combine part94_32 part94_36) (combine part94_40 part94_44)) (combine (combine part94_48 part94_52) (combine part94_56 part94_60))))

end Levine.RankThreeLowCharts
