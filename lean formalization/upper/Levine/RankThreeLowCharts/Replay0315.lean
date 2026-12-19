import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data18

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal315 (_ : Nat) (_ : List Nat) := false

theorem tags315 : row315.agrees = true := by kernel_check_true

private theorem part315_0 : Segment (row315.fastSlot terminal315) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part315_4 : Segment (row315.fastSlot terminal315) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part315_8 : Segment (row315.fastSlot terminal315) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part315_12 : Segment (row315.fastSlot terminal315) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part315_16 : Segment (row315.fastSlot terminal315) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part315_20 : Segment (row315.fastSlot terminal315) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part315_24 : Segment (row315.fastSlot terminal315) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part315_28 : Segment (row315.fastSlot terminal315) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part315_32 : Segment (row315.fastSlot terminal315) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part315_36 : Segment (row315.fastSlot terminal315) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part315_40 : Segment (row315.fastSlot terminal315) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part315_44 : Segment (row315.fastSlot terminal315) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part315_48 : Segment (row315.fastSlot terminal315) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part315_52 : Segment (row315.fastSlot terminal315) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part315_56 : Segment (row315.fastSlot terminal315) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part315_60 : Segment (row315.fastSlot terminal315) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay315 : row315.run terminal315 = true :=
  row315.run_of_fast_segment (by decide) terminal315 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part315_0 part315_4) (combine part315_8 part315_12)) (combine (combine part315_16 part315_20) (combine part315_24 part315_28))) (combine (combine (combine part315_32 part315_36) (combine part315_40 part315_44)) (combine (combine part315_48 part315_52) (combine part315_56 part315_60))))

end Levine.RankThreeLowCharts
