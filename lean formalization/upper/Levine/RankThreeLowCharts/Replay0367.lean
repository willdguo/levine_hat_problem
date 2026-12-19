import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data21

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal367 (_ : Nat) (_ : List Nat) := false

theorem tags367 : row367.agrees = true := by kernel_check_true

private theorem part367_0 : Segment (row367.fastSlot terminal367) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part367_4 : Segment (row367.fastSlot terminal367) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part367_8 : Segment (row367.fastSlot terminal367) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part367_12 : Segment (row367.fastSlot terminal367) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part367_16 : Segment (row367.fastSlot terminal367) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part367_20 : Segment (row367.fastSlot terminal367) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part367_24 : Segment (row367.fastSlot terminal367) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part367_28 : Segment (row367.fastSlot terminal367) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part367_32 : Segment (row367.fastSlot terminal367) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part367_36 : Segment (row367.fastSlot terminal367) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part367_40 : Segment (row367.fastSlot terminal367) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part367_44 : Segment (row367.fastSlot terminal367) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part367_48 : Segment (row367.fastSlot terminal367) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part367_52 : Segment (row367.fastSlot terminal367) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part367_56 : Segment (row367.fastSlot terminal367) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part367_60 : Segment (row367.fastSlot terminal367) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay367 : row367.run terminal367 = true :=
  row367.run_of_fast_segment (by decide) terminal367 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part367_0 part367_4) (combine part367_8 part367_12)) (combine (combine part367_16 part367_20) (combine part367_24 part367_28))) (combine (combine (combine part367_32 part367_36) (combine part367_40 part367_44)) (combine (combine part367_48 part367_52) (combine part367_56 part367_60))))

end Levine.RankThreeLowCharts
