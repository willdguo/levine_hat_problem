import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data28
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal481 (_ : Nat) (s : List Nat) := index481.lookupStars (RankThreeLowData.stars 481) s

theorem tags481 : row481.agrees = true := by kernel_check_true

private theorem part481_0 : Segment (row481.fastSlot terminal481) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part481_4 : Segment (row481.fastSlot terminal481) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part481_8 : Segment (row481.fastSlot terminal481) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part481_12 : Segment (row481.fastSlot terminal481) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part481_16 : Segment (row481.fastSlot terminal481) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part481_20 : Segment (row481.fastSlot terminal481) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part481_24 : Segment (row481.fastSlot terminal481) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part481_28 : Segment (row481.fastSlot terminal481) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part481_32 : Segment (row481.fastSlot terminal481) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part481_36 : Segment (row481.fastSlot terminal481) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part481_40 : Segment (row481.fastSlot terminal481) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part481_44 : Segment (row481.fastSlot terminal481) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part481_48 : Segment (row481.fastSlot terminal481) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part481_52 : Segment (row481.fastSlot terminal481) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part481_56 : Segment (row481.fastSlot terminal481) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part481_60 : Segment (row481.fastSlot terminal481) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay481 : row481.run terminal481 = true :=
  row481.run_of_fast_segment (by decide) terminal481 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part481_0 part481_4) (combine part481_8 part481_12)) (combine (combine part481_16 part481_20) (combine part481_24 part481_28))) (combine (combine (combine part481_32 part481_36) (combine part481_40 part481_44)) (combine (combine part481_48 part481_52) (combine part481_56 part481_60))))

end Levine.RankThreeLowCharts
