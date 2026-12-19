import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data02

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal32 (_ : Nat) (_ : List Nat) := false

theorem tags32 : row32.agrees = true := by kernel_check_true

private theorem part32_0 : Segment (row32.fastSlot terminal32) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part32_4 : Segment (row32.fastSlot terminal32) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part32_8 : Segment (row32.fastSlot terminal32) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part32_12 : Segment (row32.fastSlot terminal32) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part32_16 : Segment (row32.fastSlot terminal32) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part32_20 : Segment (row32.fastSlot terminal32) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part32_24 : Segment (row32.fastSlot terminal32) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part32_28 : Segment (row32.fastSlot terminal32) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part32_32 : Segment (row32.fastSlot terminal32) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part32_36 : Segment (row32.fastSlot terminal32) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part32_40 : Segment (row32.fastSlot terminal32) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part32_44 : Segment (row32.fastSlot terminal32) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part32_48 : Segment (row32.fastSlot terminal32) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part32_52 : Segment (row32.fastSlot terminal32) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part32_56 : Segment (row32.fastSlot terminal32) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part32_60 : Segment (row32.fastSlot terminal32) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay32 : row32.run terminal32 = true :=
  row32.run_of_fast_segment (by decide) terminal32 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part32_0 part32_4) (combine part32_8 part32_12)) (combine (combine part32_16 part32_20) (combine part32_24 part32_28))) (combine (combine (combine part32_32 part32_36) (combine part32_40 part32_44)) (combine (combine part32_48 part32_52) (combine part32_56 part32_60))))

end Levine.RankThreeLowCharts
