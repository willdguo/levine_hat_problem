import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data24

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal411 (_ : Nat) (_ : List Nat) := false

theorem tags411 : row411.agrees = true := by kernel_check_true

private theorem part411_0 : Segment (row411.fastSlot terminal411) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part411_4 : Segment (row411.fastSlot terminal411) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part411_8 : Segment (row411.fastSlot terminal411) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part411_12 : Segment (row411.fastSlot terminal411) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part411_16 : Segment (row411.fastSlot terminal411) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part411_20 : Segment (row411.fastSlot terminal411) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part411_24 : Segment (row411.fastSlot terminal411) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part411_28 : Segment (row411.fastSlot terminal411) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part411_32 : Segment (row411.fastSlot terminal411) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part411_36 : Segment (row411.fastSlot terminal411) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part411_40 : Segment (row411.fastSlot terminal411) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part411_44 : Segment (row411.fastSlot terminal411) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part411_48 : Segment (row411.fastSlot terminal411) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part411_52 : Segment (row411.fastSlot terminal411) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part411_56 : Segment (row411.fastSlot terminal411) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part411_60 : Segment (row411.fastSlot terminal411) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay411 : row411.run terminal411 = true :=
  row411.run_of_fast_segment (by decide) terminal411 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part411_0 part411_4) (combine part411_8 part411_12)) (combine (combine part411_16 part411_20) (combine part411_24 part411_28))) (combine (combine (combine part411_32 part411_36) (combine part411_40 part411_44)) (combine (combine part411_48 part411_52) (combine part411_56 part411_60))))

end Levine.RankThreeLowCharts
