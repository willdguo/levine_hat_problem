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

def terminal499 (_ : Nat) (s : List Nat) := index499.lookupStars (RankThreeLowData.stars 499) s

theorem tags499 : row499.agrees = true := by kernel_check_true

private theorem part499_0 : Segment (row499.fastSlot terminal499) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part499_4 : Segment (row499.fastSlot terminal499) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part499_8 : Segment (row499.fastSlot terminal499) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part499_12 : Segment (row499.fastSlot terminal499) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part499_16 : Segment (row499.fastSlot terminal499) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part499_20 : Segment (row499.fastSlot terminal499) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part499_24 : Segment (row499.fastSlot terminal499) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part499_28 : Segment (row499.fastSlot terminal499) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part499_32 : Segment (row499.fastSlot terminal499) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part499_36 : Segment (row499.fastSlot terminal499) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part499_40 : Segment (row499.fastSlot terminal499) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part499_44 : Segment (row499.fastSlot terminal499) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part499_48 : Segment (row499.fastSlot terminal499) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part499_52 : Segment (row499.fastSlot terminal499) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part499_56 : Segment (row499.fastSlot terminal499) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part499_60 : Segment (row499.fastSlot terminal499) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay499 : row499.run terminal499 = true :=
  row499.run_of_fast_segment (by decide) terminal499 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part499_0 part499_4) (combine part499_8 part499_12)) (combine (combine part499_16 part499_20) (combine part499_24 part499_28))) (combine (combine (combine part499_32 part499_36) (combine part499_40 part499_44)) (combine (combine part499_48 part499_52) (combine part499_56 part499_60))))

end Levine.RankThreeLowCharts
