import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data24

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal413 (_ : Nat) (_ : List Nat) := false

theorem tags413 : row413.agrees = true := by kernel_check_true

private theorem part413_0 : Segment (row413.fastSlot terminal413) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part413_4 : Segment (row413.fastSlot terminal413) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part413_8 : Segment (row413.fastSlot terminal413) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part413_12 : Segment (row413.fastSlot terminal413) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part413_16 : Segment (row413.fastSlot terminal413) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part413_20 : Segment (row413.fastSlot terminal413) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part413_24 : Segment (row413.fastSlot terminal413) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part413_28 : Segment (row413.fastSlot terminal413) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part413_32 : Segment (row413.fastSlot terminal413) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part413_36 : Segment (row413.fastSlot terminal413) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part413_40 : Segment (row413.fastSlot terminal413) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part413_44 : Segment (row413.fastSlot terminal413) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part413_48 : Segment (row413.fastSlot terminal413) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part413_52 : Segment (row413.fastSlot terminal413) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part413_56 : Segment (row413.fastSlot terminal413) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part413_60 : Segment (row413.fastSlot terminal413) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay413 : row413.run terminal413 = true :=
  row413.run_of_fast_segment (by decide) terminal413 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part413_0 part413_4) (combine part413_8 part413_12)) (combine (combine part413_16 part413_20) (combine part413_24 part413_28))) (combine (combine (combine part413_32 part413_36) (combine part413_40 part413_44)) (combine (combine part413_48 part413_52) (combine part413_56 part413_60))))

end Levine.RankThreeLowCharts
