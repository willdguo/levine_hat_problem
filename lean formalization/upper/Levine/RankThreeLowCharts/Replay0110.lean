import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data07

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal110 (_ : Nat) (_ : List Nat) := false

theorem tags110 : row110.agrees = true := by kernel_check_true

private theorem part110_0 : Segment (row110.fastSlot terminal110) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part110_4 : Segment (row110.fastSlot terminal110) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part110_8 : Segment (row110.fastSlot terminal110) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part110_12 : Segment (row110.fastSlot terminal110) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part110_16 : Segment (row110.fastSlot terminal110) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part110_20 : Segment (row110.fastSlot terminal110) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part110_24 : Segment (row110.fastSlot terminal110) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part110_28 : Segment (row110.fastSlot terminal110) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part110_32 : Segment (row110.fastSlot terminal110) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part110_36 : Segment (row110.fastSlot terminal110) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part110_40 : Segment (row110.fastSlot terminal110) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part110_44 : Segment (row110.fastSlot terminal110) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part110_48 : Segment (row110.fastSlot terminal110) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part110_52 : Segment (row110.fastSlot terminal110) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part110_56 : Segment (row110.fastSlot terminal110) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part110_60 : Segment (row110.fastSlot terminal110) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay110 : row110.run terminal110 = true :=
  row110.run_of_fast_segment (by decide) terminal110 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part110_0 part110_4) (combine part110_8 part110_12)) (combine (combine part110_16 part110_20) (combine part110_24 part110_28))) (combine (combine (combine part110_32 part110_36) (combine part110_40 part110_44)) (combine (combine part110_48 part110_52) (combine part110_56 part110_60))))

end Levine.RankThreeLowCharts
