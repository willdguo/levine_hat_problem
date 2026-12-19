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

def terminal569 (_ : Nat) (s : List Nat) := index569.lookupStars (RankThreeLowData.stars 569) s

theorem tags569 : row569.agrees = true := by kernel_check_true

private theorem part569_0 : Segment (row569.fastSlot terminal569) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part569_4 : Segment (row569.fastSlot terminal569) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part569_8 : Segment (row569.fastSlot terminal569) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part569_12 : Segment (row569.fastSlot terminal569) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part569_16 : Segment (row569.fastSlot terminal569) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part569_20 : Segment (row569.fastSlot terminal569) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part569_24 : Segment (row569.fastSlot terminal569) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part569_28 : Segment (row569.fastSlot terminal569) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part569_32 : Segment (row569.fastSlot terminal569) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part569_36 : Segment (row569.fastSlot terminal569) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part569_40 : Segment (row569.fastSlot terminal569) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part569_44 : Segment (row569.fastSlot terminal569) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part569_48 : Segment (row569.fastSlot terminal569) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part569_52 : Segment (row569.fastSlot terminal569) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part569_56 : Segment (row569.fastSlot terminal569) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part569_60 : Segment (row569.fastSlot terminal569) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay569 : row569.run terminal569 = true :=
  row569.run_of_fast_segment (by decide) terminal569 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part569_0 part569_4) (combine part569_8 part569_12)) (combine (combine part569_16 part569_20) (combine part569_24 part569_28))) (combine (combine (combine part569_32 part569_36) (combine part569_40 part569_44)) (combine (combine part569_48 part569_52) (combine part569_56 part569_60))))

end Levine.RankThreeLowCharts
