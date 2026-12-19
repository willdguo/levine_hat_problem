import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data34
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal593 (_ : Nat) (s : List Nat) := index593.lookupStars (RankThreeLowData.stars 593) s

theorem tags593 : row593.agrees = true := by kernel_check_true

private theorem part593_0 : Segment (row593.fastSlot terminal593) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part593_4 : Segment (row593.fastSlot terminal593) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part593_8 : Segment (row593.fastSlot terminal593) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part593_12 : Segment (row593.fastSlot terminal593) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part593_16 : Segment (row593.fastSlot terminal593) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part593_20 : Segment (row593.fastSlot terminal593) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part593_24 : Segment (row593.fastSlot terminal593) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part593_28 : Segment (row593.fastSlot terminal593) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part593_32 : Segment (row593.fastSlot terminal593) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part593_36 : Segment (row593.fastSlot terminal593) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part593_40 : Segment (row593.fastSlot terminal593) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part593_44 : Segment (row593.fastSlot terminal593) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part593_48 : Segment (row593.fastSlot terminal593) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part593_52 : Segment (row593.fastSlot terminal593) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part593_56 : Segment (row593.fastSlot terminal593) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part593_60 : Segment (row593.fastSlot terminal593) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay593 : row593.run terminal593 = true :=
  row593.run_of_fast_segment (by decide) terminal593 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part593_0 part593_4) (combine part593_8 part593_12)) (combine (combine part593_16 part593_20) (combine part593_24 part593_28))) (combine (combine (combine part593_32 part593_36) (combine part593_40 part593_44)) (combine (combine part593_48 part593_52) (combine part593_56 part593_60))))

end Levine.RankThreeLowCharts
