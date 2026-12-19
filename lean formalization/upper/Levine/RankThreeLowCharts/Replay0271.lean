import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data15

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal271 (_ : Nat) (_ : List Nat) := false

theorem tags271 : row271.agrees = true := by kernel_check_true

private theorem part271_0 : Segment (row271.fastSlot terminal271) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part271_4 : Segment (row271.fastSlot terminal271) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part271_8 : Segment (row271.fastSlot terminal271) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part271_12 : Segment (row271.fastSlot terminal271) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part271_16 : Segment (row271.fastSlot terminal271) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part271_20 : Segment (row271.fastSlot terminal271) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part271_24 : Segment (row271.fastSlot terminal271) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part271_28 : Segment (row271.fastSlot terminal271) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part271_32 : Segment (row271.fastSlot terminal271) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part271_36 : Segment (row271.fastSlot terminal271) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part271_40 : Segment (row271.fastSlot terminal271) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part271_44 : Segment (row271.fastSlot terminal271) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part271_48 : Segment (row271.fastSlot terminal271) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part271_52 : Segment (row271.fastSlot terminal271) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part271_56 : Segment (row271.fastSlot terminal271) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part271_60 : Segment (row271.fastSlot terminal271) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay271 : row271.run terminal271 = true :=
  row271.run_of_fast_segment (by decide) terminal271 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part271_0 part271_4) (combine part271_8 part271_12)) (combine (combine part271_16 part271_20) (combine part271_24 part271_28))) (combine (combine (combine part271_32 part271_36) (combine part271_40 part271_44)) (combine (combine part271_48 part271_52) (combine part271_56 part271_60))))

end Levine.RankThreeLowCharts
