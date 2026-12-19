import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data04

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal60 (_ : Nat) (_ : List Nat) := false

theorem tags60 : row60.agrees = true := by kernel_check_true

private theorem part60_0 : Segment (row60.fastSlot terminal60) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part60_4 : Segment (row60.fastSlot terminal60) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part60_8 : Segment (row60.fastSlot terminal60) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part60_12 : Segment (row60.fastSlot terminal60) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part60_16 : Segment (row60.fastSlot terminal60) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part60_20 : Segment (row60.fastSlot terminal60) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part60_24 : Segment (row60.fastSlot terminal60) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part60_28 : Segment (row60.fastSlot terminal60) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part60_32 : Segment (row60.fastSlot terminal60) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part60_36 : Segment (row60.fastSlot terminal60) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part60_40 : Segment (row60.fastSlot terminal60) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part60_44 : Segment (row60.fastSlot terminal60) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part60_48 : Segment (row60.fastSlot terminal60) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part60_52 : Segment (row60.fastSlot terminal60) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part60_56 : Segment (row60.fastSlot terminal60) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part60_60 : Segment (row60.fastSlot terminal60) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay60 : row60.run terminal60 = true :=
  row60.run_of_fast_segment (by decide) terminal60 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part60_0 part60_4) (combine part60_8 part60_12)) (combine (combine part60_16 part60_20) (combine part60_24 part60_28))) (combine (combine (combine part60_32 part60_36) (combine part60_40 part60_44)) (combine (combine part60_48 part60_52) (combine part60_56 part60_60))))

end Levine.RankThreeLowCharts
