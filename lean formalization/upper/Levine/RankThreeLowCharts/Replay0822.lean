import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data41

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal822 (_ : Nat) (_ : List Nat) := false

theorem tags822 : row822.agrees = true := by kernel_check_true

private theorem part822_0 : Segment (row822.fastSlot terminal822) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part822_4 : Segment (row822.fastSlot terminal822) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part822_8 : Segment (row822.fastSlot terminal822) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part822_12 : Segment (row822.fastSlot terminal822) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part822_16 : Segment (row822.fastSlot terminal822) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part822_20 : Segment (row822.fastSlot terminal822) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part822_24 : Segment (row822.fastSlot terminal822) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part822_28 : Segment (row822.fastSlot terminal822) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part822_32 : Segment (row822.fastSlot terminal822) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part822_36 : Segment (row822.fastSlot terminal822) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part822_40 : Segment (row822.fastSlot terminal822) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part822_44 : Segment (row822.fastSlot terminal822) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part822_48 : Segment (row822.fastSlot terminal822) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part822_52 : Segment (row822.fastSlot terminal822) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part822_56 : Segment (row822.fastSlot terminal822) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part822_60 : Segment (row822.fastSlot terminal822) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay822 : row822.run terminal822 = true :=
  row822.run_of_fast_segment (by decide) terminal822 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part822_0 part822_4) (combine part822_8 part822_12)) (combine (combine part822_16 part822_20) (combine part822_24 part822_28))) (combine (combine (combine part822_32 part822_36) (combine part822_40 part822_44)) (combine (combine part822_48 part822_52) (combine part822_56 part822_60))))

end Levine.RankThreeLowCharts
