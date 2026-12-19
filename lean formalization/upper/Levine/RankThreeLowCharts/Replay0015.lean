import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data00

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal15 (_ : Nat) (_ : List Nat) := false

theorem tags15 : row15.agrees = true := by kernel_check_true

private theorem part15_0 : Segment (row15.fastSlot terminal15) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part15_4 : Segment (row15.fastSlot terminal15) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part15_8 : Segment (row15.fastSlot terminal15) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part15_12 : Segment (row15.fastSlot terminal15) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part15_16 : Segment (row15.fastSlot terminal15) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part15_20 : Segment (row15.fastSlot terminal15) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part15_24 : Segment (row15.fastSlot terminal15) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part15_28 : Segment (row15.fastSlot terminal15) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part15_32 : Segment (row15.fastSlot terminal15) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part15_36 : Segment (row15.fastSlot terminal15) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part15_40 : Segment (row15.fastSlot terminal15) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part15_44 : Segment (row15.fastSlot terminal15) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part15_48 : Segment (row15.fastSlot terminal15) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part15_52 : Segment (row15.fastSlot terminal15) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part15_56 : Segment (row15.fastSlot terminal15) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part15_60 : Segment (row15.fastSlot terminal15) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay15 : row15.run terminal15 = true :=
  row15.run_of_fast_segment (by decide) terminal15 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part15_0 part15_4) (combine part15_8 part15_12)) (combine (combine part15_16 part15_20) (combine part15_24 part15_28))) (combine (combine (combine part15_32 part15_36) (combine part15_40 part15_44)) (combine (combine part15_48 part15_52) (combine part15_56 part15_60))))

end Levine.RankThreeLowCharts
