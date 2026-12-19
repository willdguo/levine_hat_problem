import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data17
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal305 (_ : Nat) (s : List Nat) := index305.lookupStars (RankThreeLowData.stars 305) s

theorem tags305 : row305.agrees = true := by kernel_check_true

private theorem part305_0 : Segment (row305.fastSlot terminal305) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part305_4 : Segment (row305.fastSlot terminal305) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part305_8 : Segment (row305.fastSlot terminal305) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part305_12 : Segment (row305.fastSlot terminal305) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part305_16 : Segment (row305.fastSlot terminal305) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part305_20 : Segment (row305.fastSlot terminal305) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part305_24 : Segment (row305.fastSlot terminal305) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part305_28 : Segment (row305.fastSlot terminal305) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part305_32 : Segment (row305.fastSlot terminal305) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part305_36 : Segment (row305.fastSlot terminal305) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part305_40 : Segment (row305.fastSlot terminal305) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part305_44 : Segment (row305.fastSlot terminal305) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part305_48 : Segment (row305.fastSlot terminal305) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part305_52 : Segment (row305.fastSlot terminal305) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part305_56 : Segment (row305.fastSlot terminal305) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part305_60 : Segment (row305.fastSlot terminal305) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay305 : row305.run terminal305 = true :=
  row305.run_of_fast_segment (by decide) terminal305 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part305_0 part305_4) (combine part305_8 part305_12)) (combine (combine part305_16 part305_20) (combine part305_24 part305_28))) (combine (combine (combine part305_32 part305_36) (combine part305_40 part305_44)) (combine (combine part305_48 part305_52) (combine part305_56 part305_60))))

end Levine.RankThreeLowCharts
