import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data09

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal125 (_ : Nat) (_ : List Nat) := false

theorem tags125 : row125.agrees = true := by kernel_check_true

private theorem part125_0 : Segment (row125.fastSlot terminal125) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part125_4 : Segment (row125.fastSlot terminal125) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part125_8 : Segment (row125.fastSlot terminal125) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part125_12 : Segment (row125.fastSlot terminal125) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part125_16 : Segment (row125.fastSlot terminal125) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part125_20 : Segment (row125.fastSlot terminal125) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part125_24 : Segment (row125.fastSlot terminal125) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part125_28 : Segment (row125.fastSlot terminal125) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part125_32 : Segment (row125.fastSlot terminal125) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part125_36 : Segment (row125.fastSlot terminal125) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part125_40 : Segment (row125.fastSlot terminal125) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part125_44 : Segment (row125.fastSlot terminal125) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part125_48 : Segment (row125.fastSlot terminal125) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part125_52 : Segment (row125.fastSlot terminal125) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part125_56 : Segment (row125.fastSlot terminal125) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part125_60 : Segment (row125.fastSlot terminal125) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay125 : row125.run terminal125 = true :=
  row125.run_of_fast_segment (by decide) terminal125 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part125_0 part125_4) (combine part125_8 part125_12)) (combine (combine part125_16 part125_20) (combine part125_24 part125_28))) (combine (combine (combine part125_32 part125_36) (combine part125_40 part125_44)) (combine (combine part125_48 part125_52) (combine part125_56 part125_60))))

end Levine.RankThreeLowCharts
