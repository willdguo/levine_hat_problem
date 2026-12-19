import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data13

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal237 (_ : Nat) (_ : List Nat) := false

theorem tags237 : row237.agrees = true := by kernel_check_true

private theorem part237_0 : Segment (row237.fastSlot terminal237) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part237_4 : Segment (row237.fastSlot terminal237) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part237_8 : Segment (row237.fastSlot terminal237) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part237_12 : Segment (row237.fastSlot terminal237) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part237_16 : Segment (row237.fastSlot terminal237) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part237_20 : Segment (row237.fastSlot terminal237) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part237_24 : Segment (row237.fastSlot terminal237) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part237_28 : Segment (row237.fastSlot terminal237) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part237_32 : Segment (row237.fastSlot terminal237) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part237_36 : Segment (row237.fastSlot terminal237) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part237_40 : Segment (row237.fastSlot terminal237) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part237_44 : Segment (row237.fastSlot terminal237) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part237_48 : Segment (row237.fastSlot terminal237) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part237_52 : Segment (row237.fastSlot terminal237) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part237_56 : Segment (row237.fastSlot terminal237) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part237_60 : Segment (row237.fastSlot terminal237) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay237 : row237.run terminal237 = true :=
  row237.run_of_fast_segment (by decide) terminal237 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part237_0 part237_4) (combine part237_8 part237_12)) (combine (combine part237_16 part237_20) (combine part237_24 part237_28))) (combine (combine (combine part237_32 part237_36) (combine part237_40 part237_44)) (combine (combine part237_48 part237_52) (combine part237_56 part237_60))))

end Levine.RankThreeLowCharts
