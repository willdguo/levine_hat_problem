import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data31

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal529 (_ : Nat) (_ : List Nat) := false

theorem tags529 : row529.agrees = true := by kernel_check_true

private theorem part529_0 : Segment (row529.fastSlot terminal529) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part529_4 : Segment (row529.fastSlot terminal529) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part529_8 : Segment (row529.fastSlot terminal529) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part529_12 : Segment (row529.fastSlot terminal529) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part529_16 : Segment (row529.fastSlot terminal529) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part529_20 : Segment (row529.fastSlot terminal529) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part529_24 : Segment (row529.fastSlot terminal529) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part529_28 : Segment (row529.fastSlot terminal529) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part529_32 : Segment (row529.fastSlot terminal529) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part529_36 : Segment (row529.fastSlot terminal529) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part529_40 : Segment (row529.fastSlot terminal529) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part529_44 : Segment (row529.fastSlot terminal529) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part529_48 : Segment (row529.fastSlot terminal529) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part529_52 : Segment (row529.fastSlot terminal529) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part529_56 : Segment (row529.fastSlot terminal529) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part529_60 : Segment (row529.fastSlot terminal529) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay529 : row529.run terminal529 = true :=
  row529.run_of_fast_segment (by decide) terminal529 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part529_0 part529_4) (combine part529_8 part529_12)) (combine (combine part529_16 part529_20) (combine part529_24 part529_28))) (combine (combine (combine part529_32 part529_36) (combine part529_40 part529_44)) (combine (combine part529_48 part529_52) (combine part529_56 part529_60))))

end Levine.RankThreeLowCharts
