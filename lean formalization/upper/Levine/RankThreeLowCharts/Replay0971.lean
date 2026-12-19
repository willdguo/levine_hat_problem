import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data43
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal971 (_ : Nat) (s : List Nat) := index971.lookupStars (RankThreeLowData.stars 971) s

theorem tags971 : row971.agrees = true := by kernel_check_true

private theorem part971_0 : Segment (row971.fastSlot terminal971) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part971_4 : Segment (row971.fastSlot terminal971) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part971_8 : Segment (row971.fastSlot terminal971) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part971_12 : Segment (row971.fastSlot terminal971) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part971_16 : Segment (row971.fastSlot terminal971) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part971_20 : Segment (row971.fastSlot terminal971) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part971_24 : Segment (row971.fastSlot terminal971) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part971_28 : Segment (row971.fastSlot terminal971) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part971_32 : Segment (row971.fastSlot terminal971) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part971_36 : Segment (row971.fastSlot terminal971) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part971_40 : Segment (row971.fastSlot terminal971) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part971_44 : Segment (row971.fastSlot terminal971) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part971_48 : Segment (row971.fastSlot terminal971) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part971_52 : Segment (row971.fastSlot terminal971) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part971_56 : Segment (row971.fastSlot terminal971) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part971_60 : Segment (row971.fastSlot terminal971) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay971 : row971.run terminal971 = true :=
  row971.run_of_fast_segment (by decide) terminal971 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part971_0 part971_4) (combine part971_8 part971_12)) (combine (combine part971_16 part971_20) (combine part971_24 part971_28))) (combine (combine (combine part971_32 part971_36) (combine part971_40 part971_44)) (combine (combine part971_48 part971_52) (combine part971_56 part971_60))))

end Levine.RankThreeLowCharts
