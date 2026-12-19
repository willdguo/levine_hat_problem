import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data23

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal382 (_ : Nat) (_ : List Nat) := false

theorem tags382 : row382.agrees = true := by kernel_check_true

private theorem part382_0 : Segment (row382.fastSlot terminal382) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part382_4 : Segment (row382.fastSlot terminal382) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part382_8 : Segment (row382.fastSlot terminal382) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part382_12 : Segment (row382.fastSlot terminal382) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part382_16 : Segment (row382.fastSlot terminal382) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part382_20 : Segment (row382.fastSlot terminal382) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part382_24 : Segment (row382.fastSlot terminal382) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part382_28 : Segment (row382.fastSlot terminal382) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part382_32 : Segment (row382.fastSlot terminal382) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part382_36 : Segment (row382.fastSlot terminal382) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part382_40 : Segment (row382.fastSlot terminal382) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part382_44 : Segment (row382.fastSlot terminal382) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part382_48 : Segment (row382.fastSlot terminal382) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part382_52 : Segment (row382.fastSlot terminal382) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part382_56 : Segment (row382.fastSlot terminal382) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part382_60 : Segment (row382.fastSlot terminal382) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay382 : row382.run terminal382 = true :=
  row382.run_of_fast_segment (by decide) terminal382 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part382_0 part382_4) (combine part382_8 part382_12)) (combine (combine part382_16 part382_20) (combine part382_24 part382_28))) (combine (combine (combine part382_32 part382_36) (combine part382_40 part382_44)) (combine (combine part382_48 part382_52) (combine part382_56 part382_60))))

end Levine.RankThreeLowCharts
