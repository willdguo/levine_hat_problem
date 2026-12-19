import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data41

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal825 (_ : Nat) (_ : List Nat) := false

theorem tags825 : row825.agrees = true := by kernel_check_true

private theorem part825_0 : Segment (row825.fastSlot terminal825) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part825_4 : Segment (row825.fastSlot terminal825) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part825_8 : Segment (row825.fastSlot terminal825) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part825_12 : Segment (row825.fastSlot terminal825) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part825_16 : Segment (row825.fastSlot terminal825) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part825_20 : Segment (row825.fastSlot terminal825) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part825_24 : Segment (row825.fastSlot terminal825) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part825_28 : Segment (row825.fastSlot terminal825) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part825_32 : Segment (row825.fastSlot terminal825) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part825_36 : Segment (row825.fastSlot terminal825) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part825_40 : Segment (row825.fastSlot terminal825) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part825_44 : Segment (row825.fastSlot terminal825) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part825_48 : Segment (row825.fastSlot terminal825) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part825_52 : Segment (row825.fastSlot terminal825) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part825_56 : Segment (row825.fastSlot terminal825) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part825_60 : Segment (row825.fastSlot terminal825) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay825 : row825.run terminal825 = true :=
  row825.run_of_fast_segment (by decide) terminal825 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part825_0 part825_4) (combine part825_8 part825_12)) (combine (combine part825_16 part825_20) (combine part825_24 part825_28))) (combine (combine (combine part825_32 part825_36) (combine part825_40 part825_44)) (combine (combine part825_48 part825_52) (combine part825_56 part825_60))))

end Levine.RankThreeLowCharts
