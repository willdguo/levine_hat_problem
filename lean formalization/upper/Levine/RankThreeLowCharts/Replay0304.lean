import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data17
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal304 (_ : Nat) (s : List Nat) := index304.lookupStars (RankThreeLowData.stars 304) s

theorem tags304 : row304.agrees = true := by kernel_check_true

private theorem part304_0 : Segment (row304.fastSlot terminal304) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part304_4 : Segment (row304.fastSlot terminal304) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part304_8 : Segment (row304.fastSlot terminal304) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part304_12 : Segment (row304.fastSlot terminal304) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part304_16 : Segment (row304.fastSlot terminal304) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part304_20 : Segment (row304.fastSlot terminal304) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part304_24 : Segment (row304.fastSlot terminal304) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part304_28 : Segment (row304.fastSlot terminal304) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part304_32 : Segment (row304.fastSlot terminal304) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part304_36 : Segment (row304.fastSlot terminal304) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part304_40 : Segment (row304.fastSlot terminal304) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part304_44 : Segment (row304.fastSlot terminal304) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part304_48 : Segment (row304.fastSlot terminal304) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part304_52 : Segment (row304.fastSlot terminal304) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part304_56 : Segment (row304.fastSlot terminal304) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part304_60 : Segment (row304.fastSlot terminal304) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay304 : row304.run terminal304 = true :=
  row304.run_of_fast_segment (by decide) terminal304 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part304_0 part304_4) (combine part304_8 part304_12)) (combine (combine part304_16 part304_20) (combine part304_24 part304_28))) (combine (combine (combine part304_32 part304_36) (combine part304_40 part304_44)) (combine (combine part304_48 part304_52) (combine part304_56 part304_60))))

end Levine.RankThreeLowCharts
