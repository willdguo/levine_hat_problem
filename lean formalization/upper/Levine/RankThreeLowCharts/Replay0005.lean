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

def terminal5 (_ : Nat) (s : List Nat) := index5.lookupStars (RankThreeLowData.stars 5) s

theorem tags5 : row5.agrees = true := by kernel_check_true

private theorem part5_0 : Segment (row5.fastSlot terminal5) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part5_4 : Segment (row5.fastSlot terminal5) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part5_8 : Segment (row5.fastSlot terminal5) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part5_12 : Segment (row5.fastSlot terminal5) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part5_16 : Segment (row5.fastSlot terminal5) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part5_20 : Segment (row5.fastSlot terminal5) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part5_24 : Segment (row5.fastSlot terminal5) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part5_28 : Segment (row5.fastSlot terminal5) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part5_32 : Segment (row5.fastSlot terminal5) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part5_36 : Segment (row5.fastSlot terminal5) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part5_40 : Segment (row5.fastSlot terminal5) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part5_44 : Segment (row5.fastSlot terminal5) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part5_48 : Segment (row5.fastSlot terminal5) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part5_52 : Segment (row5.fastSlot terminal5) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part5_56 : Segment (row5.fastSlot terminal5) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part5_60 : Segment (row5.fastSlot terminal5) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay5 : row5.run terminal5 = true :=
  row5.run_of_fast_segment (by decide) terminal5 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part5_0 part5_4) (combine part5_8 part5_12)) (combine (combine part5_16 part5_20) (combine part5_24 part5_28))) (combine (combine (combine part5_32 part5_36) (combine part5_40 part5_44)) (combine (combine part5_48 part5_52) (combine part5_56 part5_60))))

end Levine.RankThreeLowCharts
