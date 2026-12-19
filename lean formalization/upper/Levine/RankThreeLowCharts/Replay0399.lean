import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data24
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal399 (_ : Nat) (s : List Nat) := index399.lookupStars (RankThreeLowData.stars 399) s

theorem tags399 : row399.agrees = true := by kernel_check_true

private theorem part399_0 : Segment (row399.fastSlot terminal399) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part399_4 : Segment (row399.fastSlot terminal399) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part399_8 : Segment (row399.fastSlot terminal399) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part399_12 : Segment (row399.fastSlot terminal399) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part399_16 : Segment (row399.fastSlot terminal399) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part399_20 : Segment (row399.fastSlot terminal399) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part399_24 : Segment (row399.fastSlot terminal399) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part399_28 : Segment (row399.fastSlot terminal399) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part399_32 : Segment (row399.fastSlot terminal399) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part399_36 : Segment (row399.fastSlot terminal399) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part399_40 : Segment (row399.fastSlot terminal399) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part399_44 : Segment (row399.fastSlot terminal399) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part399_48 : Segment (row399.fastSlot terminal399) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part399_52 : Segment (row399.fastSlot terminal399) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part399_56 : Segment (row399.fastSlot terminal399) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part399_60 : Segment (row399.fastSlot terminal399) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay399 : row399.run terminal399 = true :=
  row399.run_of_fast_segment (by decide) terminal399 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part399_0 part399_4) (combine part399_8 part399_12)) (combine (combine part399_16 part399_20) (combine part399_24 part399_28))) (combine (combine (combine part399_32 part399_36) (combine part399_40 part399_44)) (combine (combine part399_48 part399_52) (combine part399_56 part399_60))))

end Levine.RankThreeLowCharts
