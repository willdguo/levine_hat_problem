import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data19
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal332 (_ : Nat) (s : List Nat) := index332.lookupStars (RankThreeLowData.stars 332) s

theorem tags332 : row332.agrees = true := by kernel_check_true

private theorem part332_0 : Segment (row332.fastSlot terminal332) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part332_4 : Segment (row332.fastSlot terminal332) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part332_8 : Segment (row332.fastSlot terminal332) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part332_12 : Segment (row332.fastSlot terminal332) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part332_16 : Segment (row332.fastSlot terminal332) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part332_20 : Segment (row332.fastSlot terminal332) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part332_24 : Segment (row332.fastSlot terminal332) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part332_28 : Segment (row332.fastSlot terminal332) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part332_32 : Segment (row332.fastSlot terminal332) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part332_36 : Segment (row332.fastSlot terminal332) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part332_40 : Segment (row332.fastSlot terminal332) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part332_44 : Segment (row332.fastSlot terminal332) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part332_48 : Segment (row332.fastSlot terminal332) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part332_52 : Segment (row332.fastSlot terminal332) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part332_56 : Segment (row332.fastSlot terminal332) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part332_60 : Segment (row332.fastSlot terminal332) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay332 : row332.run terminal332 = true :=
  row332.run_of_fast_segment (by decide) terminal332 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part332_0 part332_4) (combine part332_8 part332_12)) (combine (combine part332_16 part332_20) (combine part332_24 part332_28))) (combine (combine (combine part332_32 part332_36) (combine part332_40 part332_44)) (combine (combine part332_48 part332_52) (combine part332_56 part332_60))))

end Levine.RankThreeLowCharts
