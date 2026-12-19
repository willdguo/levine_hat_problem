import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data21

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal366 (_ : Nat) (_ : List Nat) := false

theorem tags366 : row366.agrees = true := by kernel_check_true

private theorem part366_0 : Segment (row366.fastSlot terminal366) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part366_4 : Segment (row366.fastSlot terminal366) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part366_8 : Segment (row366.fastSlot terminal366) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part366_12 : Segment (row366.fastSlot terminal366) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part366_16 : Segment (row366.fastSlot terminal366) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part366_20 : Segment (row366.fastSlot terminal366) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part366_24 : Segment (row366.fastSlot terminal366) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part366_28 : Segment (row366.fastSlot terminal366) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part366_32 : Segment (row366.fastSlot terminal366) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part366_36 : Segment (row366.fastSlot terminal366) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part366_40 : Segment (row366.fastSlot terminal366) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part366_44 : Segment (row366.fastSlot terminal366) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part366_48 : Segment (row366.fastSlot terminal366) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part366_52 : Segment (row366.fastSlot terminal366) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part366_56 : Segment (row366.fastSlot terminal366) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part366_60 : Segment (row366.fastSlot terminal366) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay366 : row366.run terminal366 = true :=
  row366.run_of_fast_segment (by decide) terminal366 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part366_0 part366_4) (combine part366_8 part366_12)) (combine (combine part366_16 part366_20) (combine part366_24 part366_28))) (combine (combine (combine part366_32 part366_36) (combine part366_40 part366_44)) (combine (combine part366_48 part366_52) (combine part366_56 part366_60))))

end Levine.RankThreeLowCharts
