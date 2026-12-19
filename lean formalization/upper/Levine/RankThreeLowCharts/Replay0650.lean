import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data37

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal650 (_ : Nat) (_ : List Nat) := false

theorem tags650 : row650.agrees = true := by kernel_check_true

private theorem part650_0 : Segment (row650.fastSlot terminal650) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part650_4 : Segment (row650.fastSlot terminal650) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part650_8 : Segment (row650.fastSlot terminal650) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part650_12 : Segment (row650.fastSlot terminal650) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part650_16 : Segment (row650.fastSlot terminal650) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part650_20 : Segment (row650.fastSlot terminal650) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part650_24 : Segment (row650.fastSlot terminal650) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part650_28 : Segment (row650.fastSlot terminal650) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part650_32 : Segment (row650.fastSlot terminal650) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part650_36 : Segment (row650.fastSlot terminal650) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part650_40 : Segment (row650.fastSlot terminal650) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part650_44 : Segment (row650.fastSlot terminal650) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part650_48 : Segment (row650.fastSlot terminal650) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part650_52 : Segment (row650.fastSlot terminal650) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part650_56 : Segment (row650.fastSlot terminal650) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part650_60 : Segment (row650.fastSlot terminal650) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay650 : row650.run terminal650 = true :=
  row650.run_of_fast_segment (by decide) terminal650 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part650_0 part650_4) (combine part650_8 part650_12)) (combine (combine part650_16 part650_20) (combine part650_24 part650_28))) (combine (combine (combine part650_32 part650_36) (combine part650_40 part650_44)) (combine (combine part650_48 part650_52) (combine part650_56 part650_60))))

end Levine.RankThreeLowCharts
