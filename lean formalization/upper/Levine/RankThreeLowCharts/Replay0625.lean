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

def terminal625 (_ : Nat) (s : List Nat) := index625.lookupStars (RankThreeLowData.stars 625) s

theorem tags625 : row625.agrees = true := by kernel_check_true

private theorem part625_0 : Segment (row625.fastSlot terminal625) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part625_4 : Segment (row625.fastSlot terminal625) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part625_8 : Segment (row625.fastSlot terminal625) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part625_12 : Segment (row625.fastSlot terminal625) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part625_16 : Segment (row625.fastSlot terminal625) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part625_20 : Segment (row625.fastSlot terminal625) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part625_24 : Segment (row625.fastSlot terminal625) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part625_28 : Segment (row625.fastSlot terminal625) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part625_32 : Segment (row625.fastSlot terminal625) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part625_36 : Segment (row625.fastSlot terminal625) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part625_40 : Segment (row625.fastSlot terminal625) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part625_44 : Segment (row625.fastSlot terminal625) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part625_48 : Segment (row625.fastSlot terminal625) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part625_52 : Segment (row625.fastSlot terminal625) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part625_56 : Segment (row625.fastSlot terminal625) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part625_60 : Segment (row625.fastSlot terminal625) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay625 : row625.run terminal625 = true :=
  row625.run_of_fast_segment (by decide) terminal625 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part625_0 part625_4) (combine part625_8 part625_12)) (combine (combine part625_16 part625_20) (combine part625_24 part625_28))) (combine (combine (combine part625_32 part625_36) (combine part625_40 part625_44)) (combine (combine part625_48 part625_52) (combine part625_56 part625_60))))

end Levine.RankThreeLowCharts
