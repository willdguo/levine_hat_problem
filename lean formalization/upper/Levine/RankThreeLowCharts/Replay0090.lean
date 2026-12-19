import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data06
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal90 (_ : Nat) (s : List Nat) := index90.lookupStars (RankThreeLowData.stars 90) s

theorem tags90 : row90.agrees = true := by kernel_check_true

private theorem part90_0 : Segment (row90.fastSlot terminal90) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part90_4 : Segment (row90.fastSlot terminal90) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part90_8 : Segment (row90.fastSlot terminal90) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part90_12 : Segment (row90.fastSlot terminal90) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part90_16 : Segment (row90.fastSlot terminal90) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part90_20 : Segment (row90.fastSlot terminal90) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part90_24 : Segment (row90.fastSlot terminal90) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part90_28 : Segment (row90.fastSlot terminal90) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part90_32 : Segment (row90.fastSlot terminal90) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part90_36 : Segment (row90.fastSlot terminal90) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part90_40 : Segment (row90.fastSlot terminal90) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part90_44 : Segment (row90.fastSlot terminal90) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part90_48 : Segment (row90.fastSlot terminal90) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part90_52 : Segment (row90.fastSlot terminal90) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part90_56 : Segment (row90.fastSlot terminal90) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part90_60 : Segment (row90.fastSlot terminal90) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay90 : row90.run terminal90 = true :=
  row90.run_of_fast_segment (by decide) terminal90 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part90_0 part90_4) (combine part90_8 part90_12)) (combine (combine part90_16 part90_20) (combine part90_24 part90_28))) (combine (combine (combine part90_32 part90_36) (combine part90_40 part90_44)) (combine (combine part90_48 part90_52) (combine part90_56 part90_60))))

end Levine.RankThreeLowCharts
