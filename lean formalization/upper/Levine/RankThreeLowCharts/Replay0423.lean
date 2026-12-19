import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data25

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal423 (_ : Nat) (_ : List Nat) := false

theorem tags423 : row423.agrees = true := by kernel_check_true

private theorem part423_0 : Segment (row423.fastSlot terminal423) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part423_4 : Segment (row423.fastSlot terminal423) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part423_8 : Segment (row423.fastSlot terminal423) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part423_12 : Segment (row423.fastSlot terminal423) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part423_16 : Segment (row423.fastSlot terminal423) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part423_20 : Segment (row423.fastSlot terminal423) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part423_24 : Segment (row423.fastSlot terminal423) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part423_28 : Segment (row423.fastSlot terminal423) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part423_32 : Segment (row423.fastSlot terminal423) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part423_36 : Segment (row423.fastSlot terminal423) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part423_40 : Segment (row423.fastSlot terminal423) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part423_44 : Segment (row423.fastSlot terminal423) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part423_48 : Segment (row423.fastSlot terminal423) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part423_52 : Segment (row423.fastSlot terminal423) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part423_56 : Segment (row423.fastSlot terminal423) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part423_60 : Segment (row423.fastSlot terminal423) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay423 : row423.run terminal423 = true :=
  row423.run_of_fast_segment (by decide) terminal423 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part423_0 part423_4) (combine part423_8 part423_12)) (combine (combine part423_16 part423_20) (combine part423_24 part423_28))) (combine (combine (combine part423_32 part423_36) (combine part423_40 part423_44)) (combine (combine part423_48 part423_52) (combine part423_56 part423_60))))

end Levine.RankThreeLowCharts
