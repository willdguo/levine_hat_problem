import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data42

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal854 (_ : Nat) (_ : List Nat) := false

theorem tags854 : row854.agrees = true := by kernel_check_true

private theorem part854_0 : Segment (row854.fastSlot terminal854) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part854_4 : Segment (row854.fastSlot terminal854) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part854_8 : Segment (row854.fastSlot terminal854) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part854_12 : Segment (row854.fastSlot terminal854) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part854_16 : Segment (row854.fastSlot terminal854) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part854_20 : Segment (row854.fastSlot terminal854) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part854_24 : Segment (row854.fastSlot terminal854) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part854_28 : Segment (row854.fastSlot terminal854) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part854_32 : Segment (row854.fastSlot terminal854) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part854_36 : Segment (row854.fastSlot terminal854) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part854_40 : Segment (row854.fastSlot terminal854) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part854_44 : Segment (row854.fastSlot terminal854) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part854_48 : Segment (row854.fastSlot terminal854) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part854_52 : Segment (row854.fastSlot terminal854) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part854_56 : Segment (row854.fastSlot terminal854) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part854_60 : Segment (row854.fastSlot terminal854) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay854 : row854.run terminal854 = true :=
  row854.run_of_fast_segment (by decide) terminal854 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part854_0 part854_4) (combine part854_8 part854_12)) (combine (combine part854_16 part854_20) (combine part854_24 part854_28))) (combine (combine (combine part854_32 part854_36) (combine part854_40 part854_44)) (combine (combine part854_48 part854_52) (combine part854_56 part854_60))))

end Levine.RankThreeLowCharts
