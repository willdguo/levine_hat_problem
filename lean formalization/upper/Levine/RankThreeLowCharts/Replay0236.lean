import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data13
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal236 (_ : Nat) (s : List Nat) := index236.lookupStars (RankThreeLowData.stars 236) s

theorem tags236 : row236.agrees = true := by kernel_check_true

private theorem part236_0 : Segment (row236.fastSlot terminal236) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part236_4 : Segment (row236.fastSlot terminal236) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part236_8 : Segment (row236.fastSlot terminal236) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part236_12 : Segment (row236.fastSlot terminal236) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part236_16 : Segment (row236.fastSlot terminal236) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part236_20 : Segment (row236.fastSlot terminal236) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part236_24 : Segment (row236.fastSlot terminal236) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part236_28 : Segment (row236.fastSlot terminal236) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part236_32 : Segment (row236.fastSlot terminal236) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part236_36 : Segment (row236.fastSlot terminal236) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part236_40 : Segment (row236.fastSlot terminal236) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part236_44 : Segment (row236.fastSlot terminal236) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part236_48 : Segment (row236.fastSlot terminal236) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part236_52 : Segment (row236.fastSlot terminal236) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part236_56 : Segment (row236.fastSlot terminal236) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part236_60 : Segment (row236.fastSlot terminal236) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay236 : row236.run terminal236 = true :=
  row236.run_of_fast_segment (by decide) terminal236 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part236_0 part236_4) (combine part236_8 part236_12)) (combine (combine part236_16 part236_20) (combine part236_24 part236_28))) (combine (combine (combine part236_32 part236_36) (combine part236_40 part236_44)) (combine (combine part236_48 part236_52) (combine part236_56 part236_60))))

end Levine.RankThreeLowCharts
