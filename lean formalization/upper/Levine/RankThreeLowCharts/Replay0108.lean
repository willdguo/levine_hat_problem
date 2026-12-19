import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data07

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal108 (_ : Nat) (_ : List Nat) := false

theorem tags108 : row108.agrees = true := by kernel_check_true

private theorem part108_0 : Segment (row108.fastSlot terminal108) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part108_4 : Segment (row108.fastSlot terminal108) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part108_8 : Segment (row108.fastSlot terminal108) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part108_12 : Segment (row108.fastSlot terminal108) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part108_16 : Segment (row108.fastSlot terminal108) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part108_20 : Segment (row108.fastSlot terminal108) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part108_24 : Segment (row108.fastSlot terminal108) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part108_28 : Segment (row108.fastSlot terminal108) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part108_32 : Segment (row108.fastSlot terminal108) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part108_36 : Segment (row108.fastSlot terminal108) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part108_40 : Segment (row108.fastSlot terminal108) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part108_44 : Segment (row108.fastSlot terminal108) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part108_48 : Segment (row108.fastSlot terminal108) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part108_52 : Segment (row108.fastSlot terminal108) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part108_56 : Segment (row108.fastSlot terminal108) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part108_60 : Segment (row108.fastSlot terminal108) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay108 : row108.run terminal108 = true :=
  row108.run_of_fast_segment (by decide) terminal108 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part108_0 part108_4) (combine part108_8 part108_12)) (combine (combine part108_16 part108_20) (combine part108_24 part108_28))) (combine (combine (combine part108_32 part108_36) (combine part108_40 part108_44)) (combine (combine part108_48 part108_52) (combine part108_56 part108_60))))

end Levine.RankThreeLowCharts
