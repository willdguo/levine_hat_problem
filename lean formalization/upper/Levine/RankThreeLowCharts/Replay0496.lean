import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data29
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal496 (_ : Nat) (s : List Nat) := index496.lookupStars (RankThreeLowData.stars 496) s

theorem tags496 : row496.agrees = true := by kernel_check_true

private theorem part496_0 : Segment (row496.fastSlot terminal496) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part496_4 : Segment (row496.fastSlot terminal496) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part496_8 : Segment (row496.fastSlot terminal496) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part496_12 : Segment (row496.fastSlot terminal496) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part496_16 : Segment (row496.fastSlot terminal496) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part496_20 : Segment (row496.fastSlot terminal496) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part496_24 : Segment (row496.fastSlot terminal496) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part496_28 : Segment (row496.fastSlot terminal496) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part496_32 : Segment (row496.fastSlot terminal496) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part496_36 : Segment (row496.fastSlot terminal496) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part496_40 : Segment (row496.fastSlot terminal496) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part496_44 : Segment (row496.fastSlot terminal496) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part496_48 : Segment (row496.fastSlot terminal496) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part496_52 : Segment (row496.fastSlot terminal496) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part496_56 : Segment (row496.fastSlot terminal496) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part496_60 : Segment (row496.fastSlot terminal496) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay496 : row496.run terminal496 = true :=
  row496.run_of_fast_segment (by decide) terminal496 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part496_0 part496_4) (combine part496_8 part496_12)) (combine (combine part496_16 part496_20) (combine part496_24 part496_28))) (combine (combine (combine part496_32 part496_36) (combine part496_40 part496_44)) (combine (combine part496_48 part496_52) (combine part496_56 part496_60))))

end Levine.RankThreeLowCharts
