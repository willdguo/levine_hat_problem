import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data23

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal384 (_ : Nat) (_ : List Nat) := false

theorem tags384 : row384.agrees = true := by kernel_check_true

private theorem part384_0 : Segment (row384.fastSlot terminal384) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part384_4 : Segment (row384.fastSlot terminal384) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part384_8 : Segment (row384.fastSlot terminal384) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part384_12 : Segment (row384.fastSlot terminal384) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part384_16 : Segment (row384.fastSlot terminal384) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part384_20 : Segment (row384.fastSlot terminal384) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part384_24 : Segment (row384.fastSlot terminal384) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part384_28 : Segment (row384.fastSlot terminal384) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part384_32 : Segment (row384.fastSlot terminal384) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part384_36 : Segment (row384.fastSlot terminal384) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part384_40 : Segment (row384.fastSlot terminal384) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part384_44 : Segment (row384.fastSlot terminal384) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part384_48 : Segment (row384.fastSlot terminal384) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part384_52 : Segment (row384.fastSlot terminal384) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part384_56 : Segment (row384.fastSlot terminal384) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part384_60 : Segment (row384.fastSlot terminal384) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay384 : row384.run terminal384 = true :=
  row384.run_of_fast_segment (by decide) terminal384 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part384_0 part384_4) (combine part384_8 part384_12)) (combine (combine part384_16 part384_20) (combine part384_24 part384_28))) (combine (combine (combine part384_32 part384_36) (combine part384_40 part384_44)) (combine (combine part384_48 part384_52) (combine part384_56 part384_60))))

end Levine.RankThreeLowCharts
