import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data05

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal74 (_ : Nat) (_ : List Nat) := false

theorem tags74 : row74.agrees = true := by kernel_check_true

private theorem part74_0 : Segment (row74.fastSlot terminal74) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part74_4 : Segment (row74.fastSlot terminal74) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part74_8 : Segment (row74.fastSlot terminal74) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part74_12 : Segment (row74.fastSlot terminal74) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part74_16 : Segment (row74.fastSlot terminal74) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part74_20 : Segment (row74.fastSlot terminal74) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part74_24 : Segment (row74.fastSlot terminal74) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part74_28 : Segment (row74.fastSlot terminal74) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part74_32 : Segment (row74.fastSlot terminal74) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part74_36 : Segment (row74.fastSlot terminal74) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part74_40 : Segment (row74.fastSlot terminal74) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part74_44 : Segment (row74.fastSlot terminal74) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part74_48 : Segment (row74.fastSlot terminal74) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part74_52 : Segment (row74.fastSlot terminal74) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part74_56 : Segment (row74.fastSlot terminal74) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part74_60 : Segment (row74.fastSlot terminal74) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay74 : row74.run terminal74 = true :=
  row74.run_of_fast_segment (by decide) terminal74 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part74_0 part74_4) (combine part74_8 part74_12)) (combine (combine part74_16 part74_20) (combine part74_24 part74_28))) (combine (combine (combine part74_32 part74_36) (combine part74_40 part74_44)) (combine (combine part74_48 part74_52) (combine part74_56 part74_60))))

end Levine.RankThreeLowCharts
