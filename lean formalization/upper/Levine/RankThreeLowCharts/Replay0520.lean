import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data30
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal520 (_ : Nat) (s : List Nat) := index520.lookupStars (RankThreeLowData.stars 520) s

theorem tags520 : row520.agrees = true := by kernel_check_true

private theorem part520_0 : Segment (row520.fastSlot terminal520) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part520_4 : Segment (row520.fastSlot terminal520) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part520_8 : Segment (row520.fastSlot terminal520) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part520_12 : Segment (row520.fastSlot terminal520) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part520_16 : Segment (row520.fastSlot terminal520) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part520_20 : Segment (row520.fastSlot terminal520) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part520_24 : Segment (row520.fastSlot terminal520) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part520_28 : Segment (row520.fastSlot terminal520) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part520_32 : Segment (row520.fastSlot terminal520) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part520_36 : Segment (row520.fastSlot terminal520) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part520_40 : Segment (row520.fastSlot terminal520) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part520_44 : Segment (row520.fastSlot terminal520) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part520_48 : Segment (row520.fastSlot terminal520) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part520_52 : Segment (row520.fastSlot terminal520) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part520_56 : Segment (row520.fastSlot terminal520) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part520_60 : Segment (row520.fastSlot terminal520) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay520 : row520.run terminal520 = true :=
  row520.run_of_fast_segment (by decide) terminal520 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part520_0 part520_4) (combine part520_8 part520_12)) (combine (combine part520_16 part520_20) (combine part520_24 part520_28))) (combine (combine (combine part520_32 part520_36) (combine part520_40 part520_44)) (combine (combine part520_48 part520_52) (combine part520_56 part520_60))))

end Levine.RankThreeLowCharts
