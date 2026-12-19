import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data13

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal243 (_ : Nat) (_ : List Nat) := false

theorem tags243 : row243.agrees = true := by kernel_check_true

private theorem part243_0 : Segment (row243.fastSlot terminal243) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part243_4 : Segment (row243.fastSlot terminal243) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part243_8 : Segment (row243.fastSlot terminal243) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part243_12 : Segment (row243.fastSlot terminal243) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part243_16 : Segment (row243.fastSlot terminal243) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part243_20 : Segment (row243.fastSlot terminal243) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part243_24 : Segment (row243.fastSlot terminal243) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part243_28 : Segment (row243.fastSlot terminal243) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part243_32 : Segment (row243.fastSlot terminal243) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part243_36 : Segment (row243.fastSlot terminal243) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part243_40 : Segment (row243.fastSlot terminal243) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part243_44 : Segment (row243.fastSlot terminal243) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part243_48 : Segment (row243.fastSlot terminal243) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part243_52 : Segment (row243.fastSlot terminal243) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part243_56 : Segment (row243.fastSlot terminal243) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part243_60 : Segment (row243.fastSlot terminal243) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay243 : row243.run terminal243 = true :=
  row243.run_of_fast_segment (by decide) terminal243 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part243_0 part243_4) (combine part243_8 part243_12)) (combine (combine part243_16 part243_20) (combine part243_24 part243_28))) (combine (combine (combine part243_32 part243_36) (combine part243_40 part243_44)) (combine (combine part243_48 part243_52) (combine part243_56 part243_60))))

end Levine.RankThreeLowCharts
