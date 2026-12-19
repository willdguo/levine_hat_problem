import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data04

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal65 (_ : Nat) (_ : List Nat) := false

theorem tags65 : row65.agrees = true := by kernel_check_true

private theorem part65_0 : Segment (row65.fastSlot terminal65) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part65_4 : Segment (row65.fastSlot terminal65) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part65_8 : Segment (row65.fastSlot terminal65) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part65_12 : Segment (row65.fastSlot terminal65) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part65_16 : Segment (row65.fastSlot terminal65) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part65_20 : Segment (row65.fastSlot terminal65) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part65_24 : Segment (row65.fastSlot terminal65) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part65_28 : Segment (row65.fastSlot terminal65) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part65_32 : Segment (row65.fastSlot terminal65) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part65_36 : Segment (row65.fastSlot terminal65) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part65_40 : Segment (row65.fastSlot terminal65) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part65_44 : Segment (row65.fastSlot terminal65) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part65_48 : Segment (row65.fastSlot terminal65) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part65_52 : Segment (row65.fastSlot terminal65) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part65_56 : Segment (row65.fastSlot terminal65) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part65_60 : Segment (row65.fastSlot terminal65) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay65 : row65.run terminal65 = true :=
  row65.run_of_fast_segment (by decide) terminal65 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part65_0 part65_4) (combine part65_8 part65_12)) (combine (combine part65_16 part65_20) (combine part65_24 part65_28))) (combine (combine (combine part65_32 part65_36) (combine part65_40 part65_44)) (combine (combine part65_48 part65_52) (combine part65_56 part65_60))))

end Levine.RankThreeLowCharts
