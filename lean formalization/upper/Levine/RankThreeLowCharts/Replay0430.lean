import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data25

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal430 (_ : Nat) (_ : List Nat) := false

theorem tags430 : row430.agrees = true := by kernel_check_true

private theorem part430_0 : Segment (row430.fastSlot terminal430) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part430_4 : Segment (row430.fastSlot terminal430) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part430_8 : Segment (row430.fastSlot terminal430) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part430_12 : Segment (row430.fastSlot terminal430) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part430_16 : Segment (row430.fastSlot terminal430) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part430_20 : Segment (row430.fastSlot terminal430) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part430_24 : Segment (row430.fastSlot terminal430) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part430_28 : Segment (row430.fastSlot terminal430) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part430_32 : Segment (row430.fastSlot terminal430) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part430_36 : Segment (row430.fastSlot terminal430) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part430_40 : Segment (row430.fastSlot terminal430) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part430_44 : Segment (row430.fastSlot terminal430) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part430_48 : Segment (row430.fastSlot terminal430) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part430_52 : Segment (row430.fastSlot terminal430) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part430_56 : Segment (row430.fastSlot terminal430) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part430_60 : Segment (row430.fastSlot terminal430) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay430 : row430.run terminal430 = true :=
  row430.run_of_fast_segment (by decide) terminal430 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part430_0 part430_4) (combine part430_8 part430_12)) (combine (combine part430_16 part430_20) (combine part430_24 part430_28))) (combine (combine (combine part430_32 part430_36) (combine part430_40 part430_44)) (combine (combine part430_48 part430_52) (combine part430_56 part430_60))))

end Levine.RankThreeLowCharts
