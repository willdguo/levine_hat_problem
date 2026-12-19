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

def terminal6 (_ : Nat) (s : List Nat) := index6.lookupStars (RankThreeLowData.stars 6) s

theorem tags6 : row6.agrees = true := by kernel_check_true

private theorem part6_0 : Segment (row6.fastSlot terminal6) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part6_4 : Segment (row6.fastSlot terminal6) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part6_8 : Segment (row6.fastSlot terminal6) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part6_12 : Segment (row6.fastSlot terminal6) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part6_16 : Segment (row6.fastSlot terminal6) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part6_20 : Segment (row6.fastSlot terminal6) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part6_24 : Segment (row6.fastSlot terminal6) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part6_28 : Segment (row6.fastSlot terminal6) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part6_32 : Segment (row6.fastSlot terminal6) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part6_36 : Segment (row6.fastSlot terminal6) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part6_40 : Segment (row6.fastSlot terminal6) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part6_44 : Segment (row6.fastSlot terminal6) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part6_48 : Segment (row6.fastSlot terminal6) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part6_52 : Segment (row6.fastSlot terminal6) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part6_56 : Segment (row6.fastSlot terminal6) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part6_60 : Segment (row6.fastSlot terminal6) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay6 : row6.run terminal6 = true :=
  row6.run_of_fast_segment (by decide) terminal6 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part6_0 part6_4) (combine part6_8 part6_12)) (combine (combine part6_16 part6_20) (combine part6_24 part6_28))) (combine (combine (combine part6_32 part6_36) (combine part6_40 part6_44)) (combine (combine part6_48 part6_52) (combine part6_56 part6_60))))

end Levine.RankThreeLowCharts
