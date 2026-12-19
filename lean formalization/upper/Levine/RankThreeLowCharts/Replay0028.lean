import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data01

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal28 (_ : Nat) (_ : List Nat) := false

theorem tags28 : row28.agrees = true := by kernel_check_true

private theorem part28_0 : Segment (row28.fastSlot terminal28) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part28_4 : Segment (row28.fastSlot terminal28) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part28_8 : Segment (row28.fastSlot terminal28) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part28_12 : Segment (row28.fastSlot terminal28) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part28_16 : Segment (row28.fastSlot terminal28) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part28_20 : Segment (row28.fastSlot terminal28) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part28_24 : Segment (row28.fastSlot terminal28) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part28_28 : Segment (row28.fastSlot terminal28) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part28_32 : Segment (row28.fastSlot terminal28) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part28_36 : Segment (row28.fastSlot terminal28) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part28_40 : Segment (row28.fastSlot terminal28) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part28_44 : Segment (row28.fastSlot terminal28) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part28_48 : Segment (row28.fastSlot terminal28) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part28_52 : Segment (row28.fastSlot terminal28) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part28_56 : Segment (row28.fastSlot terminal28) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part28_60 : Segment (row28.fastSlot terminal28) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay28 : row28.run terminal28 = true :=
  row28.run_of_fast_segment (by decide) terminal28 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part28_0 part28_4) (combine part28_8 part28_12)) (combine (combine part28_16 part28_20) (combine part28_24 part28_28))) (combine (combine (combine part28_32 part28_36) (combine part28_40 part28_44)) (combine (combine part28_48 part28_52) (combine part28_56 part28_60))))

end Levine.RankThreeLowCharts
