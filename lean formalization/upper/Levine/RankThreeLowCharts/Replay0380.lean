import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data23

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal380 (_ : Nat) (_ : List Nat) := false

theorem tags380 : row380.agrees = true := by kernel_check_true

private theorem part380_0 : Segment (row380.fastSlot terminal380) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part380_4 : Segment (row380.fastSlot terminal380) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part380_8 : Segment (row380.fastSlot terminal380) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part380_12 : Segment (row380.fastSlot terminal380) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part380_16 : Segment (row380.fastSlot terminal380) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part380_20 : Segment (row380.fastSlot terminal380) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part380_24 : Segment (row380.fastSlot terminal380) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part380_28 : Segment (row380.fastSlot terminal380) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part380_32 : Segment (row380.fastSlot terminal380) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part380_36 : Segment (row380.fastSlot terminal380) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part380_40 : Segment (row380.fastSlot terminal380) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part380_44 : Segment (row380.fastSlot terminal380) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part380_48 : Segment (row380.fastSlot terminal380) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part380_52 : Segment (row380.fastSlot terminal380) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part380_56 : Segment (row380.fastSlot terminal380) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part380_60 : Segment (row380.fastSlot terminal380) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay380 : row380.run terminal380 = true :=
  row380.run_of_fast_segment (by decide) terminal380 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part380_0 part380_4) (combine part380_8 part380_12)) (combine (combine part380_16 part380_20) (combine part380_24 part380_28))) (combine (combine (combine part380_32 part380_36) (combine part380_40 part380_44)) (combine (combine part380_48 part380_52) (combine part380_56 part380_60))))

end Levine.RankThreeLowCharts
