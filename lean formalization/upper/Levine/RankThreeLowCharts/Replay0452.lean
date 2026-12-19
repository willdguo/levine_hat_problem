import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data27

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal452 (_ : Nat) (_ : List Nat) := false

theorem tags452 : row452.agrees = true := by kernel_check_true

private theorem part452_0 : Segment (row452.fastSlot terminal452) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part452_4 : Segment (row452.fastSlot terminal452) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part452_8 : Segment (row452.fastSlot terminal452) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part452_12 : Segment (row452.fastSlot terminal452) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part452_16 : Segment (row452.fastSlot terminal452) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part452_20 : Segment (row452.fastSlot terminal452) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part452_24 : Segment (row452.fastSlot terminal452) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part452_28 : Segment (row452.fastSlot terminal452) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part452_32 : Segment (row452.fastSlot terminal452) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part452_36 : Segment (row452.fastSlot terminal452) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part452_40 : Segment (row452.fastSlot terminal452) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part452_44 : Segment (row452.fastSlot terminal452) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part452_48 : Segment (row452.fastSlot terminal452) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part452_52 : Segment (row452.fastSlot terminal452) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part452_56 : Segment (row452.fastSlot terminal452) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part452_60 : Segment (row452.fastSlot terminal452) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay452 : row452.run terminal452 = true :=
  row452.run_of_fast_segment (by decide) terminal452 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part452_0 part452_4) (combine part452_8 part452_12)) (combine (combine part452_16 part452_20) (combine part452_24 part452_28))) (combine (combine (combine part452_32 part452_36) (combine part452_40 part452_44)) (combine (combine part452_48 part452_52) (combine part452_56 part452_60))))

end Levine.RankThreeLowCharts
