import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data03

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal46 (_ : Nat) (_ : List Nat) := false

theorem tags46 : row46.agrees = true := by kernel_check_true

private theorem part46_0 : Segment (row46.fastSlot terminal46) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part46_4 : Segment (row46.fastSlot terminal46) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part46_8 : Segment (row46.fastSlot terminal46) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part46_12 : Segment (row46.fastSlot terminal46) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part46_16 : Segment (row46.fastSlot terminal46) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part46_20 : Segment (row46.fastSlot terminal46) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part46_24 : Segment (row46.fastSlot terminal46) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part46_28 : Segment (row46.fastSlot terminal46) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part46_32 : Segment (row46.fastSlot terminal46) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part46_36 : Segment (row46.fastSlot terminal46) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part46_40 : Segment (row46.fastSlot terminal46) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part46_44 : Segment (row46.fastSlot terminal46) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part46_48 : Segment (row46.fastSlot terminal46) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part46_52 : Segment (row46.fastSlot terminal46) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part46_56 : Segment (row46.fastSlot terminal46) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part46_60 : Segment (row46.fastSlot terminal46) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay46 : row46.run terminal46 = true :=
  row46.run_of_fast_segment (by decide) terminal46 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part46_0 part46_4) (combine part46_8 part46_12)) (combine (combine part46_16 part46_20) (combine part46_24 part46_28))) (combine (combine (combine part46_32 part46_36) (combine part46_40 part46_44)) (combine (combine part46_48 part46_52) (combine part46_56 part46_60))))

end Levine.RankThreeLowCharts
