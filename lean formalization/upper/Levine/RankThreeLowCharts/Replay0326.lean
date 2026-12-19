import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data19

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal326 (_ : Nat) (_ : List Nat) := false

theorem tags326 : row326.agrees = true := by kernel_check_true

private theorem part326_0 : Segment (row326.fastSlot terminal326) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part326_4 : Segment (row326.fastSlot terminal326) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part326_8 : Segment (row326.fastSlot terminal326) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part326_12 : Segment (row326.fastSlot terminal326) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part326_16 : Segment (row326.fastSlot terminal326) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part326_20 : Segment (row326.fastSlot terminal326) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part326_24 : Segment (row326.fastSlot terminal326) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part326_28 : Segment (row326.fastSlot terminal326) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part326_32 : Segment (row326.fastSlot terminal326) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part326_36 : Segment (row326.fastSlot terminal326) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part326_40 : Segment (row326.fastSlot terminal326) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part326_44 : Segment (row326.fastSlot terminal326) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part326_48 : Segment (row326.fastSlot terminal326) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part326_52 : Segment (row326.fastSlot terminal326) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part326_56 : Segment (row326.fastSlot terminal326) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part326_60 : Segment (row326.fastSlot terminal326) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay326 : row326.run terminal326 = true :=
  row326.run_of_fast_segment (by decide) terminal326 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part326_0 part326_4) (combine part326_8 part326_12)) (combine (combine part326_16 part326_20) (combine part326_24 part326_28))) (combine (combine (combine part326_32 part326_36) (combine part326_40 part326_44)) (combine (combine part326_48 part326_52) (combine part326_56 part326_60))))

end Levine.RankThreeLowCharts
