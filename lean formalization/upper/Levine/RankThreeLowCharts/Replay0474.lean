import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data28

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal474 (_ : Nat) (_ : List Nat) := false

theorem tags474 : row474.agrees = true := by kernel_check_true

private theorem part474_0 : Segment (row474.fastSlot terminal474) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part474_4 : Segment (row474.fastSlot terminal474) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part474_8 : Segment (row474.fastSlot terminal474) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part474_12 : Segment (row474.fastSlot terminal474) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part474_16 : Segment (row474.fastSlot terminal474) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part474_20 : Segment (row474.fastSlot terminal474) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part474_24 : Segment (row474.fastSlot terminal474) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part474_28 : Segment (row474.fastSlot terminal474) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part474_32 : Segment (row474.fastSlot terminal474) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part474_36 : Segment (row474.fastSlot terminal474) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part474_40 : Segment (row474.fastSlot terminal474) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part474_44 : Segment (row474.fastSlot terminal474) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part474_48 : Segment (row474.fastSlot terminal474) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part474_52 : Segment (row474.fastSlot terminal474) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part474_56 : Segment (row474.fastSlot terminal474) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part474_60 : Segment (row474.fastSlot terminal474) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay474 : row474.run terminal474 = true :=
  row474.run_of_fast_segment (by decide) terminal474 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part474_0 part474_4) (combine part474_8 part474_12)) (combine (combine part474_16 part474_20) (combine part474_24 part474_28))) (combine (combine (combine part474_32 part474_36) (combine part474_40 part474_44)) (combine (combine part474_48 part474_52) (combine part474_56 part474_60))))

end Levine.RankThreeLowCharts
