import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data21

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal356 (_ : Nat) (_ : List Nat) := false

theorem tags356 : row356.agrees = true := by kernel_check_true

private theorem part356_0 : Segment (row356.fastSlot terminal356) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part356_4 : Segment (row356.fastSlot terminal356) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part356_8 : Segment (row356.fastSlot terminal356) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part356_12 : Segment (row356.fastSlot terminal356) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part356_16 : Segment (row356.fastSlot terminal356) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part356_20 : Segment (row356.fastSlot terminal356) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part356_24 : Segment (row356.fastSlot terminal356) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part356_28 : Segment (row356.fastSlot terminal356) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part356_32 : Segment (row356.fastSlot terminal356) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part356_36 : Segment (row356.fastSlot terminal356) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part356_40 : Segment (row356.fastSlot terminal356) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part356_44 : Segment (row356.fastSlot terminal356) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part356_48 : Segment (row356.fastSlot terminal356) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part356_52 : Segment (row356.fastSlot terminal356) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part356_56 : Segment (row356.fastSlot terminal356) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part356_60 : Segment (row356.fastSlot terminal356) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay356 : row356.run terminal356 = true :=
  row356.run_of_fast_segment (by decide) terminal356 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part356_0 part356_4) (combine part356_8 part356_12)) (combine (combine part356_16 part356_20) (combine part356_24 part356_28))) (combine (combine (combine part356_32 part356_36) (combine part356_40 part356_44)) (combine (combine part356_48 part356_52) (combine part356_56 part356_60))))

end Levine.RankThreeLowCharts
