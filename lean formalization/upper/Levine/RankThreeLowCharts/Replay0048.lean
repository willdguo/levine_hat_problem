import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data03

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal48 (_ : Nat) (_ : List Nat) := false

theorem tags48 : row48.agrees = true := by kernel_check_true

private theorem part48_0 : Segment (row48.fastSlot terminal48) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part48_4 : Segment (row48.fastSlot terminal48) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part48_8 : Segment (row48.fastSlot terminal48) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part48_12 : Segment (row48.fastSlot terminal48) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part48_16 : Segment (row48.fastSlot terminal48) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part48_20 : Segment (row48.fastSlot terminal48) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part48_24 : Segment (row48.fastSlot terminal48) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part48_28 : Segment (row48.fastSlot terminal48) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part48_32 : Segment (row48.fastSlot terminal48) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part48_36 : Segment (row48.fastSlot terminal48) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part48_40 : Segment (row48.fastSlot terminal48) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part48_44 : Segment (row48.fastSlot terminal48) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part48_48 : Segment (row48.fastSlot terminal48) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part48_52 : Segment (row48.fastSlot terminal48) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part48_56 : Segment (row48.fastSlot terminal48) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part48_60 : Segment (row48.fastSlot terminal48) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay48 : row48.run terminal48 = true :=
  row48.run_of_fast_segment (by decide) terminal48 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part48_0 part48_4) (combine part48_8 part48_12)) (combine (combine part48_16 part48_20) (combine part48_24 part48_28))) (combine (combine (combine part48_32 part48_36) (combine part48_40 part48_44)) (combine (combine part48_48 part48_52) (combine part48_56 part48_60))))

end Levine.RankThreeLowCharts
