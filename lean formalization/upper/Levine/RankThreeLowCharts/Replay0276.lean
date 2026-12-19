import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data15
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal276 (_ : Nat) (s : List Nat) := index276.lookupStars (RankThreeLowData.stars 276) s

theorem tags276 : row276.agrees = true := by kernel_check_true

private theorem part276_0 : Segment (row276.fastSlot terminal276) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part276_4 : Segment (row276.fastSlot terminal276) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part276_8 : Segment (row276.fastSlot terminal276) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part276_12 : Segment (row276.fastSlot terminal276) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part276_16 : Segment (row276.fastSlot terminal276) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part276_20 : Segment (row276.fastSlot terminal276) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part276_24 : Segment (row276.fastSlot terminal276) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part276_28 : Segment (row276.fastSlot terminal276) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part276_32 : Segment (row276.fastSlot terminal276) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part276_36 : Segment (row276.fastSlot terminal276) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part276_40 : Segment (row276.fastSlot terminal276) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part276_44 : Segment (row276.fastSlot terminal276) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part276_48 : Segment (row276.fastSlot terminal276) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part276_52 : Segment (row276.fastSlot terminal276) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part276_56 : Segment (row276.fastSlot terminal276) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part276_60 : Segment (row276.fastSlot terminal276) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay276 : row276.run terminal276 = true :=
  row276.run_of_fast_segment (by decide) terminal276 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part276_0 part276_4) (combine part276_8 part276_12)) (combine (combine part276_16 part276_20) (combine part276_24 part276_28))) (combine (combine (combine part276_32 part276_36) (combine part276_40 part276_44)) (combine (combine part276_48 part276_52) (combine part276_56 part276_60))))

end Levine.RankThreeLowCharts
