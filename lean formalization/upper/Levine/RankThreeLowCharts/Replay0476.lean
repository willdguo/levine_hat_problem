import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data28
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal476 (_ : Nat) (s : List Nat) := index476.lookupStars (RankThreeLowData.stars 476) s

theorem tags476 : row476.agrees = true := by kernel_check_true

private theorem part476_0 : Segment (row476.fastSlot terminal476) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part476_4 : Segment (row476.fastSlot terminal476) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part476_8 : Segment (row476.fastSlot terminal476) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part476_12 : Segment (row476.fastSlot terminal476) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part476_16 : Segment (row476.fastSlot terminal476) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part476_20 : Segment (row476.fastSlot terminal476) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part476_24 : Segment (row476.fastSlot terminal476) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part476_28 : Segment (row476.fastSlot terminal476) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part476_32 : Segment (row476.fastSlot terminal476) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part476_36 : Segment (row476.fastSlot terminal476) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part476_40 : Segment (row476.fastSlot terminal476) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part476_44 : Segment (row476.fastSlot terminal476) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part476_48 : Segment (row476.fastSlot terminal476) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part476_52 : Segment (row476.fastSlot terminal476) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part476_56 : Segment (row476.fastSlot terminal476) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part476_60 : Segment (row476.fastSlot terminal476) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay476 : row476.run terminal476 = true :=
  row476.run_of_fast_segment (by decide) terminal476 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part476_0 part476_4) (combine part476_8 part476_12)) (combine (combine part476_16 part476_20) (combine part476_24 part476_28))) (combine (combine (combine part476_32 part476_36) (combine part476_40 part476_44)) (combine (combine part476_48 part476_52) (combine part476_56 part476_60))))

end Levine.RankThreeLowCharts
