import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data11

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal164 (_ : Nat) (_ : List Nat) := false

theorem tags164 : row164.agrees = true := by kernel_check_true

private theorem part164_0 : Segment (row164.fastSlot terminal164) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part164_4 : Segment (row164.fastSlot terminal164) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part164_8 : Segment (row164.fastSlot terminal164) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part164_12 : Segment (row164.fastSlot terminal164) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part164_16 : Segment (row164.fastSlot terminal164) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part164_20 : Segment (row164.fastSlot terminal164) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part164_24 : Segment (row164.fastSlot terminal164) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part164_28 : Segment (row164.fastSlot terminal164) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part164_32 : Segment (row164.fastSlot terminal164) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part164_36 : Segment (row164.fastSlot terminal164) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part164_40 : Segment (row164.fastSlot terminal164) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part164_44 : Segment (row164.fastSlot terminal164) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part164_48 : Segment (row164.fastSlot terminal164) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part164_52 : Segment (row164.fastSlot terminal164) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part164_56 : Segment (row164.fastSlot terminal164) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part164_60 : Segment (row164.fastSlot terminal164) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay164 : row164.run terminal164 = true :=
  row164.run_of_fast_segment (by decide) terminal164 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part164_0 part164_4) (combine part164_8 part164_12)) (combine (combine part164_16 part164_20) (combine part164_24 part164_28))) (combine (combine (combine part164_32 part164_36) (combine part164_40 part164_44)) (combine (combine part164_48 part164_52) (combine part164_56 part164_60))))

end Levine.RankThreeLowCharts
