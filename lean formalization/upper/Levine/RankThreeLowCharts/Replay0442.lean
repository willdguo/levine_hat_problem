import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data26
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal442 (_ : Nat) (s : List Nat) := index442.lookupStars (RankThreeLowData.stars 442) s

theorem tags442 : row442.agrees = true := by kernel_check_true

private theorem part442_0 : Segment (row442.fastSlot terminal442) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part442_4 : Segment (row442.fastSlot terminal442) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part442_8 : Segment (row442.fastSlot terminal442) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part442_12 : Segment (row442.fastSlot terminal442) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part442_16 : Segment (row442.fastSlot terminal442) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part442_20 : Segment (row442.fastSlot terminal442) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part442_24 : Segment (row442.fastSlot terminal442) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part442_28 : Segment (row442.fastSlot terminal442) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part442_32 : Segment (row442.fastSlot terminal442) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part442_36 : Segment (row442.fastSlot terminal442) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part442_40 : Segment (row442.fastSlot terminal442) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part442_44 : Segment (row442.fastSlot terminal442) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part442_48 : Segment (row442.fastSlot terminal442) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part442_52 : Segment (row442.fastSlot terminal442) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part442_56 : Segment (row442.fastSlot terminal442) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part442_60 : Segment (row442.fastSlot terminal442) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay442 : row442.run terminal442 = true :=
  row442.run_of_fast_segment (by decide) terminal442 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part442_0 part442_4) (combine part442_8 part442_12)) (combine (combine part442_16 part442_20) (combine part442_24 part442_28))) (combine (combine (combine part442_32 part442_36) (combine part442_40 part442_44)) (combine (combine part442_48 part442_52) (combine part442_56 part442_60))))

end Levine.RankThreeLowCharts
