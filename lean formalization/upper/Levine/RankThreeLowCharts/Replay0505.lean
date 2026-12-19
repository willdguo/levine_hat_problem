import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data29

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal505 (_ : Nat) (_ : List Nat) := false

theorem tags505 : row505.agrees = true := by kernel_check_true

private theorem part505_0 : Segment (row505.fastSlot terminal505) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part505_4 : Segment (row505.fastSlot terminal505) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part505_8 : Segment (row505.fastSlot terminal505) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part505_12 : Segment (row505.fastSlot terminal505) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part505_16 : Segment (row505.fastSlot terminal505) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part505_20 : Segment (row505.fastSlot terminal505) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part505_24 : Segment (row505.fastSlot terminal505) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part505_28 : Segment (row505.fastSlot terminal505) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part505_32 : Segment (row505.fastSlot terminal505) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part505_36 : Segment (row505.fastSlot terminal505) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part505_40 : Segment (row505.fastSlot terminal505) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part505_44 : Segment (row505.fastSlot terminal505) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part505_48 : Segment (row505.fastSlot terminal505) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part505_52 : Segment (row505.fastSlot terminal505) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part505_56 : Segment (row505.fastSlot terminal505) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part505_60 : Segment (row505.fastSlot terminal505) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay505 : row505.run terminal505 = true :=
  row505.run_of_fast_segment (by decide) terminal505 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part505_0 part505_4) (combine part505_8 part505_12)) (combine (combine part505_16 part505_20) (combine part505_24 part505_28))) (combine (combine (combine part505_32 part505_36) (combine part505_40 part505_44)) (combine (combine part505_48 part505_52) (combine part505_56 part505_60))))

end Levine.RankThreeLowCharts
