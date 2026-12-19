import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data42

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal881 (_ : Nat) (_ : List Nat) := false

theorem tags881 : row881.agrees = true := by kernel_check_true

private theorem part881_0 : Segment (row881.fastSlot terminal881) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part881_4 : Segment (row881.fastSlot terminal881) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part881_8 : Segment (row881.fastSlot terminal881) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part881_12 : Segment (row881.fastSlot terminal881) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part881_16 : Segment (row881.fastSlot terminal881) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part881_20 : Segment (row881.fastSlot terminal881) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part881_24 : Segment (row881.fastSlot terminal881) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part881_28 : Segment (row881.fastSlot terminal881) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part881_32 : Segment (row881.fastSlot terminal881) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part881_36 : Segment (row881.fastSlot terminal881) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part881_40 : Segment (row881.fastSlot terminal881) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part881_44 : Segment (row881.fastSlot terminal881) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part881_48 : Segment (row881.fastSlot terminal881) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part881_52 : Segment (row881.fastSlot terminal881) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part881_56 : Segment (row881.fastSlot terminal881) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part881_60 : Segment (row881.fastSlot terminal881) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay881 : row881.run terminal881 = true :=
  row881.run_of_fast_segment (by decide) terminal881 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part881_0 part881_4) (combine part881_8 part881_12)) (combine (combine part881_16 part881_20) (combine part881_24 part881_28))) (combine (combine (combine part881_32 part881_36) (combine part881_40 part881_44)) (combine (combine part881_48 part881_52) (combine part881_56 part881_60))))

end Levine.RankThreeLowCharts
