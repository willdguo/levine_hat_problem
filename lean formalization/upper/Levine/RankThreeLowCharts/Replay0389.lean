import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data23

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal389 (_ : Nat) (_ : List Nat) := false

theorem tags389 : row389.agrees = true := by kernel_check_true

private theorem part389_0 : Segment (row389.fastSlot terminal389) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part389_4 : Segment (row389.fastSlot terminal389) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part389_8 : Segment (row389.fastSlot terminal389) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part389_12 : Segment (row389.fastSlot terminal389) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part389_16 : Segment (row389.fastSlot terminal389) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part389_20 : Segment (row389.fastSlot terminal389) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part389_24 : Segment (row389.fastSlot terminal389) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part389_28 : Segment (row389.fastSlot terminal389) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part389_32 : Segment (row389.fastSlot terminal389) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part389_36 : Segment (row389.fastSlot terminal389) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part389_40 : Segment (row389.fastSlot terminal389) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part389_44 : Segment (row389.fastSlot terminal389) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part389_48 : Segment (row389.fastSlot terminal389) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part389_52 : Segment (row389.fastSlot terminal389) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part389_56 : Segment (row389.fastSlot terminal389) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part389_60 : Segment (row389.fastSlot terminal389) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay389 : row389.run terminal389 = true :=
  row389.run_of_fast_segment (by decide) terminal389 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part389_0 part389_4) (combine part389_8 part389_12)) (combine (combine part389_16 part389_20) (combine part389_24 part389_28))) (combine (combine (combine part389_32 part389_36) (combine part389_40 part389_44)) (combine (combine part389_48 part389_52) (combine part389_56 part389_60))))

end Levine.RankThreeLowCharts
