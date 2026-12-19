import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data19
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal328 (_ : Nat) (s : List Nat) := index328.lookupStars (RankThreeLowData.stars 328) s

theorem tags328 : row328.agrees = true := by kernel_check_true

private theorem part328_0 : Segment (row328.fastSlot terminal328) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part328_4 : Segment (row328.fastSlot terminal328) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part328_8 : Segment (row328.fastSlot terminal328) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part328_12 : Segment (row328.fastSlot terminal328) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part328_16 : Segment (row328.fastSlot terminal328) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part328_20 : Segment (row328.fastSlot terminal328) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part328_24 : Segment (row328.fastSlot terminal328) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part328_28 : Segment (row328.fastSlot terminal328) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part328_32 : Segment (row328.fastSlot terminal328) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part328_36 : Segment (row328.fastSlot terminal328) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part328_40 : Segment (row328.fastSlot terminal328) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part328_44 : Segment (row328.fastSlot terminal328) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part328_48 : Segment (row328.fastSlot terminal328) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part328_52 : Segment (row328.fastSlot terminal328) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part328_56 : Segment (row328.fastSlot terminal328) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part328_60 : Segment (row328.fastSlot terminal328) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay328 : row328.run terminal328 = true :=
  row328.run_of_fast_segment (by decide) terminal328 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part328_0 part328_4) (combine part328_8 part328_12)) (combine (combine part328_16 part328_20) (combine part328_24 part328_28))) (combine (combine (combine part328_32 part328_36) (combine part328_40 part328_44)) (combine (combine part328_48 part328_52) (combine part328_56 part328_60))))

end Levine.RankThreeLowCharts
