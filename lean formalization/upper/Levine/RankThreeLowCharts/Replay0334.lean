import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data19

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal334 (_ : Nat) (_ : List Nat) := false

theorem tags334 : row334.agrees = true := by kernel_check_true

private theorem part334_0 : Segment (row334.fastSlot terminal334) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part334_4 : Segment (row334.fastSlot terminal334) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part334_8 : Segment (row334.fastSlot terminal334) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part334_12 : Segment (row334.fastSlot terminal334) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part334_16 : Segment (row334.fastSlot terminal334) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part334_20 : Segment (row334.fastSlot terminal334) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part334_24 : Segment (row334.fastSlot terminal334) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part334_28 : Segment (row334.fastSlot terminal334) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part334_32 : Segment (row334.fastSlot terminal334) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part334_36 : Segment (row334.fastSlot terminal334) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part334_40 : Segment (row334.fastSlot terminal334) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part334_44 : Segment (row334.fastSlot terminal334) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part334_48 : Segment (row334.fastSlot terminal334) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part334_52 : Segment (row334.fastSlot terminal334) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part334_56 : Segment (row334.fastSlot terminal334) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part334_60 : Segment (row334.fastSlot terminal334) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay334 : row334.run terminal334 = true :=
  row334.run_of_fast_segment (by decide) terminal334 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part334_0 part334_4) (combine part334_8 part334_12)) (combine (combine part334_16 part334_20) (combine part334_24 part334_28))) (combine (combine (combine part334_32 part334_36) (combine part334_40 part334_44)) (combine (combine part334_48 part334_52) (combine part334_56 part334_60))))

end Levine.RankThreeLowCharts
