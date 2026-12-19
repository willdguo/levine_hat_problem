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

def terminal9 (_ : Nat) (s : List Nat) := index9.lookupStars (RankThreeLowData.stars 9) s

theorem tags9 : row9.agrees = true := by kernel_check_true

private theorem part9_0 : Segment (row9.fastSlot terminal9) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part9_4 : Segment (row9.fastSlot terminal9) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part9_8 : Segment (row9.fastSlot terminal9) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part9_12 : Segment (row9.fastSlot terminal9) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part9_16 : Segment (row9.fastSlot terminal9) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part9_20 : Segment (row9.fastSlot terminal9) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part9_24 : Segment (row9.fastSlot terminal9) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part9_28 : Segment (row9.fastSlot terminal9) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part9_32 : Segment (row9.fastSlot terminal9) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part9_36 : Segment (row9.fastSlot terminal9) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part9_40 : Segment (row9.fastSlot terminal9) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part9_44 : Segment (row9.fastSlot terminal9) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part9_48 : Segment (row9.fastSlot terminal9) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part9_52 : Segment (row9.fastSlot terminal9) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part9_56 : Segment (row9.fastSlot terminal9) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part9_60 : Segment (row9.fastSlot terminal9) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay9 : row9.run terminal9 = true :=
  row9.run_of_fast_segment (by decide) terminal9 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part9_0 part9_4) (combine part9_8 part9_12)) (combine (combine part9_16 part9_20) (combine part9_24 part9_28))) (combine (combine (combine part9_32 part9_36) (combine part9_40 part9_44)) (combine (combine part9_48 part9_52) (combine part9_56 part9_60))))

end Levine.RankThreeLowCharts
