import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data33
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal577 (_ : Nat) (s : List Nat) := index577.lookupStars (RankThreeLowData.stars 577) s

theorem tags577 : row577.agrees = true := by kernel_check_true

private theorem part577_0 : Segment (row577.fastSlot terminal577) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part577_4 : Segment (row577.fastSlot terminal577) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part577_8 : Segment (row577.fastSlot terminal577) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part577_12 : Segment (row577.fastSlot terminal577) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part577_16 : Segment (row577.fastSlot terminal577) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part577_20 : Segment (row577.fastSlot terminal577) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part577_24 : Segment (row577.fastSlot terminal577) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part577_28 : Segment (row577.fastSlot terminal577) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part577_32 : Segment (row577.fastSlot terminal577) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part577_36 : Segment (row577.fastSlot terminal577) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part577_40 : Segment (row577.fastSlot terminal577) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part577_44 : Segment (row577.fastSlot terminal577) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part577_48 : Segment (row577.fastSlot terminal577) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part577_52 : Segment (row577.fastSlot terminal577) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part577_56 : Segment (row577.fastSlot terminal577) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part577_60 : Segment (row577.fastSlot terminal577) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay577 : row577.run terminal577 = true :=
  row577.run_of_fast_segment (by decide) terminal577 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part577_0 part577_4) (combine part577_8 part577_12)) (combine (combine part577_16 part577_20) (combine part577_24 part577_28))) (combine (combine (combine part577_32 part577_36) (combine part577_40 part577_44)) (combine (combine part577_48 part577_52) (combine part577_56 part577_60))))

end Levine.RankThreeLowCharts
