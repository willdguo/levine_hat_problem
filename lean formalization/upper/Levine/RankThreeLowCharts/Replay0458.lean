import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data27
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal458 (_ : Nat) (s : List Nat) := index458.lookupStars (RankThreeLowData.stars 458) s

theorem tags458 : row458.agrees = true := by kernel_check_true

private theorem part458_0 : Segment (row458.fastSlot terminal458) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part458_4 : Segment (row458.fastSlot terminal458) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part458_8 : Segment (row458.fastSlot terminal458) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part458_12 : Segment (row458.fastSlot terminal458) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part458_16 : Segment (row458.fastSlot terminal458) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part458_20 : Segment (row458.fastSlot terminal458) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part458_24 : Segment (row458.fastSlot terminal458) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part458_28 : Segment (row458.fastSlot terminal458) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part458_32 : Segment (row458.fastSlot terminal458) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part458_36 : Segment (row458.fastSlot terminal458) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part458_40 : Segment (row458.fastSlot terminal458) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part458_44 : Segment (row458.fastSlot terminal458) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part458_48 : Segment (row458.fastSlot terminal458) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part458_52 : Segment (row458.fastSlot terminal458) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part458_56 : Segment (row458.fastSlot terminal458) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part458_60 : Segment (row458.fastSlot terminal458) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay458 : row458.run terminal458 = true :=
  row458.run_of_fast_segment (by decide) terminal458 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part458_0 part458_4) (combine part458_8 part458_12)) (combine (combine part458_16 part458_20) (combine part458_24 part458_28))) (combine (combine (combine part458_32 part458_36) (combine part458_40 part458_44)) (combine (combine part458_48 part458_52) (combine part458_56 part458_60))))

end Levine.RankThreeLowCharts
