import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data35

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal608 (_ : Nat) (_ : List Nat) := false

theorem tags608 : row608.agrees = true := by kernel_check_true

private theorem part608_0 : Segment (row608.fastSlot terminal608) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part608_4 : Segment (row608.fastSlot terminal608) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part608_8 : Segment (row608.fastSlot terminal608) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part608_12 : Segment (row608.fastSlot terminal608) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part608_16 : Segment (row608.fastSlot terminal608) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part608_20 : Segment (row608.fastSlot terminal608) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part608_24 : Segment (row608.fastSlot terminal608) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part608_28 : Segment (row608.fastSlot terminal608) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part608_32 : Segment (row608.fastSlot terminal608) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part608_36 : Segment (row608.fastSlot terminal608) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part608_40 : Segment (row608.fastSlot terminal608) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part608_44 : Segment (row608.fastSlot terminal608) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part608_48 : Segment (row608.fastSlot terminal608) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part608_52 : Segment (row608.fastSlot terminal608) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part608_56 : Segment (row608.fastSlot terminal608) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part608_60 : Segment (row608.fastSlot terminal608) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay608 : row608.run terminal608 = true :=
  row608.run_of_fast_segment (by decide) terminal608 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part608_0 part608_4) (combine part608_8 part608_12)) (combine (combine part608_16 part608_20) (combine part608_24 part608_28))) (combine (combine (combine part608_32 part608_36) (combine part608_40 part608_44)) (combine (combine part608_48 part608_52) (combine part608_56 part608_60))))

end Levine.RankThreeLowCharts
