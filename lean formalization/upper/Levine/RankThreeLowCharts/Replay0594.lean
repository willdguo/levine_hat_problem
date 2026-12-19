import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data34

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal594 (_ : Nat) (_ : List Nat) := false

theorem tags594 : row594.agrees = true := by kernel_check_true

private theorem part594_0 : Segment (row594.fastSlot terminal594) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part594_4 : Segment (row594.fastSlot terminal594) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part594_8 : Segment (row594.fastSlot terminal594) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part594_12 : Segment (row594.fastSlot terminal594) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part594_16 : Segment (row594.fastSlot terminal594) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part594_20 : Segment (row594.fastSlot terminal594) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part594_24 : Segment (row594.fastSlot terminal594) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part594_28 : Segment (row594.fastSlot terminal594) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part594_32 : Segment (row594.fastSlot terminal594) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part594_36 : Segment (row594.fastSlot terminal594) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part594_40 : Segment (row594.fastSlot terminal594) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part594_44 : Segment (row594.fastSlot terminal594) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part594_48 : Segment (row594.fastSlot terminal594) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part594_52 : Segment (row594.fastSlot terminal594) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part594_56 : Segment (row594.fastSlot terminal594) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part594_60 : Segment (row594.fastSlot terminal594) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay594 : row594.run terminal594 = true :=
  row594.run_of_fast_segment (by decide) terminal594 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part594_0 part594_4) (combine part594_8 part594_12)) (combine (combine part594_16 part594_20) (combine part594_24 part594_28))) (combine (combine (combine part594_32 part594_36) (combine part594_40 part594_44)) (combine (combine part594_48 part594_52) (combine part594_56 part594_60))))

end Levine.RankThreeLowCharts
