import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data31
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal521 (_ : Nat) (s : List Nat) := index521.lookupStars (RankThreeLowData.stars 521) s

theorem tags521 : row521.agrees = true := by kernel_check_true

private theorem part521_0 : Segment (row521.fastSlot terminal521) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part521_4 : Segment (row521.fastSlot terminal521) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part521_8 : Segment (row521.fastSlot terminal521) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part521_12 : Segment (row521.fastSlot terminal521) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part521_16 : Segment (row521.fastSlot terminal521) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part521_20 : Segment (row521.fastSlot terminal521) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part521_24 : Segment (row521.fastSlot terminal521) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part521_28 : Segment (row521.fastSlot terminal521) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part521_32 : Segment (row521.fastSlot terminal521) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part521_36 : Segment (row521.fastSlot terminal521) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part521_40 : Segment (row521.fastSlot terminal521) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part521_44 : Segment (row521.fastSlot terminal521) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part521_48 : Segment (row521.fastSlot terminal521) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part521_52 : Segment (row521.fastSlot terminal521) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part521_56 : Segment (row521.fastSlot terminal521) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part521_60 : Segment (row521.fastSlot terminal521) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay521 : row521.run terminal521 = true :=
  row521.run_of_fast_segment (by decide) terminal521 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part521_0 part521_4) (combine part521_8 part521_12)) (combine (combine part521_16 part521_20) (combine part521_24 part521_28))) (combine (combine (combine part521_32 part521_36) (combine part521_40 part521_44)) (combine (combine part521_48 part521_52) (combine part521_56 part521_60))))

end Levine.RankThreeLowCharts
