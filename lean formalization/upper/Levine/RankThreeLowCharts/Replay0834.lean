import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data41
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal834 (_ : Nat) (s : List Nat) := index834.lookupStars (RankThreeLowData.stars 834) s

theorem tags834 : row834.agrees = true := by kernel_check_true

private theorem part834_0 : Segment (row834.fastSlot terminal834) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part834_4 : Segment (row834.fastSlot terminal834) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part834_8 : Segment (row834.fastSlot terminal834) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part834_12 : Segment (row834.fastSlot terminal834) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part834_16 : Segment (row834.fastSlot terminal834) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part834_20 : Segment (row834.fastSlot terminal834) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part834_24 : Segment (row834.fastSlot terminal834) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part834_28 : Segment (row834.fastSlot terminal834) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part834_32 : Segment (row834.fastSlot terminal834) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part834_36 : Segment (row834.fastSlot terminal834) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part834_40 : Segment (row834.fastSlot terminal834) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part834_44 : Segment (row834.fastSlot terminal834) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part834_48 : Segment (row834.fastSlot terminal834) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part834_52 : Segment (row834.fastSlot terminal834) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part834_56 : Segment (row834.fastSlot terminal834) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part834_60 : Segment (row834.fastSlot terminal834) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay834 : row834.run terminal834 = true :=
  row834.run_of_fast_segment (by decide) terminal834 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part834_0 part834_4) (combine part834_8 part834_12)) (combine (combine part834_16 part834_20) (combine part834_24 part834_28))) (combine (combine (combine part834_32 part834_36) (combine part834_40 part834_44)) (combine (combine part834_48 part834_52) (combine part834_56 part834_60))))

end Levine.RankThreeLowCharts
