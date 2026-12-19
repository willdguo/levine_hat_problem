import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data35
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal613 (_ : Nat) (s : List Nat) := index613.lookupStars (RankThreeLowData.stars 613) s

theorem tags613 : row613.agrees = true := by kernel_check_true

private theorem part613_0 : Segment (row613.fastSlot terminal613) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part613_4 : Segment (row613.fastSlot terminal613) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part613_8 : Segment (row613.fastSlot terminal613) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part613_12 : Segment (row613.fastSlot terminal613) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part613_16 : Segment (row613.fastSlot terminal613) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part613_20 : Segment (row613.fastSlot terminal613) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part613_24 : Segment (row613.fastSlot terminal613) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part613_28 : Segment (row613.fastSlot terminal613) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part613_32 : Segment (row613.fastSlot terminal613) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part613_36 : Segment (row613.fastSlot terminal613) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part613_40 : Segment (row613.fastSlot terminal613) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part613_44 : Segment (row613.fastSlot terminal613) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part613_48 : Segment (row613.fastSlot terminal613) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part613_52 : Segment (row613.fastSlot terminal613) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part613_56 : Segment (row613.fastSlot terminal613) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part613_60 : Segment (row613.fastSlot terminal613) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay613 : row613.run terminal613 = true :=
  row613.run_of_fast_segment (by decide) terminal613 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part613_0 part613_4) (combine part613_8 part613_12)) (combine (combine part613_16 part613_20) (combine part613_24 part613_28))) (combine (combine (combine part613_32 part613_36) (combine part613_40 part613_44)) (combine (combine part613_48 part613_52) (combine part613_56 part613_60))))

end Levine.RankThreeLowCharts
