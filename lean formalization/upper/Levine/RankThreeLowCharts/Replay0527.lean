import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data31

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal527 (_ : Nat) (_ : List Nat) := false

theorem tags527 : row527.agrees = true := by kernel_check_true

private theorem part527_0 : Segment (row527.fastSlot terminal527) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part527_4 : Segment (row527.fastSlot terminal527) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part527_8 : Segment (row527.fastSlot terminal527) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part527_12 : Segment (row527.fastSlot terminal527) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part527_16 : Segment (row527.fastSlot terminal527) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part527_20 : Segment (row527.fastSlot terminal527) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part527_24 : Segment (row527.fastSlot terminal527) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part527_28 : Segment (row527.fastSlot terminal527) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part527_32 : Segment (row527.fastSlot terminal527) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part527_36 : Segment (row527.fastSlot terminal527) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part527_40 : Segment (row527.fastSlot terminal527) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part527_44 : Segment (row527.fastSlot terminal527) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part527_48 : Segment (row527.fastSlot terminal527) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part527_52 : Segment (row527.fastSlot terminal527) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part527_56 : Segment (row527.fastSlot terminal527) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part527_60 : Segment (row527.fastSlot terminal527) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay527 : row527.run terminal527 = true :=
  row527.run_of_fast_segment (by decide) terminal527 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part527_0 part527_4) (combine part527_8 part527_12)) (combine (combine part527_16 part527_20) (combine part527_24 part527_28))) (combine (combine (combine part527_32 part527_36) (combine part527_40 part527_44)) (combine (combine part527_48 part527_52) (combine part527_56 part527_60))))

end Levine.RankThreeLowCharts
