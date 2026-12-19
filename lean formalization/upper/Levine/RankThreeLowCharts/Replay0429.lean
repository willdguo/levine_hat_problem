import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data25
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal429 (_ : Nat) (s : List Nat) := index429.lookupStars (RankThreeLowData.stars 429) s

theorem tags429 : row429.agrees = true := by kernel_check_true

private theorem part429_0 : Segment (row429.fastSlot terminal429) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part429_4 : Segment (row429.fastSlot terminal429) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part429_8 : Segment (row429.fastSlot terminal429) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part429_12 : Segment (row429.fastSlot terminal429) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part429_16 : Segment (row429.fastSlot terminal429) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part429_20 : Segment (row429.fastSlot terminal429) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part429_24 : Segment (row429.fastSlot terminal429) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part429_28 : Segment (row429.fastSlot terminal429) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part429_32 : Segment (row429.fastSlot terminal429) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part429_36 : Segment (row429.fastSlot terminal429) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part429_40 : Segment (row429.fastSlot terminal429) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part429_44 : Segment (row429.fastSlot terminal429) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part429_48 : Segment (row429.fastSlot terminal429) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part429_52 : Segment (row429.fastSlot terminal429) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part429_56 : Segment (row429.fastSlot terminal429) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part429_60 : Segment (row429.fastSlot terminal429) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay429 : row429.run terminal429 = true :=
  row429.run_of_fast_segment (by decide) terminal429 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part429_0 part429_4) (combine part429_8 part429_12)) (combine (combine part429_16 part429_20) (combine part429_24 part429_28))) (combine (combine (combine part429_32 part429_36) (combine part429_40 part429_44)) (combine (combine part429_48 part429_52) (combine part429_56 part429_60))))

end Levine.RankThreeLowCharts
