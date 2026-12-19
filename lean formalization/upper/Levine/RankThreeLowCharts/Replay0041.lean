import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data03
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal41 (_ : Nat) (s : List Nat) := index41.lookupStars (RankThreeLowData.stars 41) s

theorem tags41 : row41.agrees = true := by kernel_check_true

private theorem part41_0 : Segment (row41.fastSlot terminal41) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part41_4 : Segment (row41.fastSlot terminal41) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part41_8 : Segment (row41.fastSlot terminal41) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part41_12 : Segment (row41.fastSlot terminal41) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part41_16 : Segment (row41.fastSlot terminal41) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part41_20 : Segment (row41.fastSlot terminal41) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part41_24 : Segment (row41.fastSlot terminal41) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part41_28 : Segment (row41.fastSlot terminal41) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part41_32 : Segment (row41.fastSlot terminal41) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part41_36 : Segment (row41.fastSlot terminal41) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part41_40 : Segment (row41.fastSlot terminal41) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part41_44 : Segment (row41.fastSlot terminal41) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part41_48 : Segment (row41.fastSlot terminal41) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part41_52 : Segment (row41.fastSlot terminal41) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part41_56 : Segment (row41.fastSlot terminal41) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part41_60 : Segment (row41.fastSlot terminal41) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay41 : row41.run terminal41 = true :=
  row41.run_of_fast_segment (by decide) terminal41 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part41_0 part41_4) (combine part41_8 part41_12)) (combine (combine part41_16 part41_20) (combine part41_24 part41_28))) (combine (combine (combine part41_32 part41_36) (combine part41_40 part41_44)) (combine (combine part41_48 part41_52) (combine part41_56 part41_60))))

end Levine.RankThreeLowCharts
