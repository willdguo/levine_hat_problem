import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data19

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal333 (_ : Nat) (_ : List Nat) := false

theorem tags333 : row333.agrees = true := by kernel_check_true

private theorem part333_0 : Segment (row333.fastSlot terminal333) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part333_4 : Segment (row333.fastSlot terminal333) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part333_8 : Segment (row333.fastSlot terminal333) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part333_12 : Segment (row333.fastSlot terminal333) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part333_16 : Segment (row333.fastSlot terminal333) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part333_20 : Segment (row333.fastSlot terminal333) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part333_24 : Segment (row333.fastSlot terminal333) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part333_28 : Segment (row333.fastSlot terminal333) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part333_32 : Segment (row333.fastSlot terminal333) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part333_36 : Segment (row333.fastSlot terminal333) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part333_40 : Segment (row333.fastSlot terminal333) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part333_44 : Segment (row333.fastSlot terminal333) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part333_48 : Segment (row333.fastSlot terminal333) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part333_52 : Segment (row333.fastSlot terminal333) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part333_56 : Segment (row333.fastSlot terminal333) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part333_60 : Segment (row333.fastSlot terminal333) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay333 : row333.run terminal333 = true :=
  row333.run_of_fast_segment (by decide) terminal333 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part333_0 part333_4) (combine part333_8 part333_12)) (combine (combine part333_16 part333_20) (combine part333_24 part333_28))) (combine (combine (combine part333_32 part333_36) (combine part333_40 part333_44)) (combine (combine part333_48 part333_52) (combine part333_56 part333_60))))

end Levine.RankThreeLowCharts
