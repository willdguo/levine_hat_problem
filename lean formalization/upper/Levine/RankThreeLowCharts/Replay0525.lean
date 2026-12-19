import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data31
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal525 (_ : Nat) (s : List Nat) := index525.lookupStars (RankThreeLowData.stars 525) s

theorem tags525 : row525.agrees = true := by kernel_check_true

private theorem part525_0 : Segment (row525.fastSlot terminal525) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part525_4 : Segment (row525.fastSlot terminal525) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part525_8 : Segment (row525.fastSlot terminal525) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part525_12 : Segment (row525.fastSlot terminal525) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part525_16 : Segment (row525.fastSlot terminal525) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part525_20 : Segment (row525.fastSlot terminal525) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part525_24 : Segment (row525.fastSlot terminal525) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part525_28 : Segment (row525.fastSlot terminal525) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part525_32 : Segment (row525.fastSlot terminal525) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part525_36 : Segment (row525.fastSlot terminal525) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part525_40 : Segment (row525.fastSlot terminal525) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part525_44 : Segment (row525.fastSlot terminal525) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part525_48 : Segment (row525.fastSlot terminal525) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part525_52 : Segment (row525.fastSlot terminal525) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part525_56 : Segment (row525.fastSlot terminal525) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part525_60 : Segment (row525.fastSlot terminal525) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay525 : row525.run terminal525 = true :=
  row525.run_of_fast_segment (by decide) terminal525 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part525_0 part525_4) (combine part525_8 part525_12)) (combine (combine part525_16 part525_20) (combine part525_24 part525_28))) (combine (combine (combine part525_32 part525_36) (combine part525_40 part525_44)) (combine (combine part525_48 part525_52) (combine part525_56 part525_60))))

end Levine.RankThreeLowCharts
