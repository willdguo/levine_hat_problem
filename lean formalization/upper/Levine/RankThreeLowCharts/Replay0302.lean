import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data17

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal302 (_ : Nat) (_ : List Nat) := false

theorem tags302 : row302.agrees = true := by kernel_check_true

private theorem part302_0 : Segment (row302.fastSlot terminal302) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part302_4 : Segment (row302.fastSlot terminal302) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part302_8 : Segment (row302.fastSlot terminal302) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part302_12 : Segment (row302.fastSlot terminal302) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part302_16 : Segment (row302.fastSlot terminal302) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part302_20 : Segment (row302.fastSlot terminal302) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part302_24 : Segment (row302.fastSlot terminal302) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part302_28 : Segment (row302.fastSlot terminal302) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part302_32 : Segment (row302.fastSlot terminal302) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part302_36 : Segment (row302.fastSlot terminal302) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part302_40 : Segment (row302.fastSlot terminal302) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part302_44 : Segment (row302.fastSlot terminal302) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part302_48 : Segment (row302.fastSlot terminal302) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part302_52 : Segment (row302.fastSlot terminal302) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part302_56 : Segment (row302.fastSlot terminal302) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part302_60 : Segment (row302.fastSlot terminal302) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay302 : row302.run terminal302 = true :=
  row302.run_of_fast_segment (by decide) terminal302 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part302_0 part302_4) (combine part302_8 part302_12)) (combine (combine part302_16 part302_20) (combine part302_24 part302_28))) (combine (combine (combine part302_32 part302_36) (combine part302_40 part302_44)) (combine (combine part302_48 part302_52) (combine part302_56 part302_60))))

end Levine.RankThreeLowCharts
