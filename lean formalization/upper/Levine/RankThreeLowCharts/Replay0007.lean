import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data00
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal7 (_ : Nat) (s : List Nat) := index7.lookupStars (RankThreeLowData.stars 7) s

theorem tags7 : row7.agrees = true := by kernel_check_true

private theorem part7_0 : Segment (row7.fastSlot terminal7) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part7_4 : Segment (row7.fastSlot terminal7) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part7_8 : Segment (row7.fastSlot terminal7) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part7_12 : Segment (row7.fastSlot terminal7) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part7_16 : Segment (row7.fastSlot terminal7) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part7_20 : Segment (row7.fastSlot terminal7) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part7_24 : Segment (row7.fastSlot terminal7) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part7_28 : Segment (row7.fastSlot terminal7) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part7_32 : Segment (row7.fastSlot terminal7) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part7_36 : Segment (row7.fastSlot terminal7) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part7_40 : Segment (row7.fastSlot terminal7) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part7_44 : Segment (row7.fastSlot terminal7) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part7_48 : Segment (row7.fastSlot terminal7) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part7_52 : Segment (row7.fastSlot terminal7) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part7_56 : Segment (row7.fastSlot terminal7) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part7_60 : Segment (row7.fastSlot terminal7) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay7 : row7.run terminal7 = true :=
  row7.run_of_fast_segment (by decide) terminal7 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part7_0 part7_4) (combine part7_8 part7_12)) (combine (combine part7_16 part7_20) (combine part7_24 part7_28))) (combine (combine (combine part7_32 part7_36) (combine part7_40 part7_44)) (combine (combine part7_48 part7_52) (combine part7_56 part7_60))))

end Levine.RankThreeLowCharts
