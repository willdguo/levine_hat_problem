import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data09
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal141 (_ : Nat) (s : List Nat) := index141.lookupStars (RankThreeLowData.stars 141) s

theorem tags141 : row141.agrees = true := by kernel_check_true

private theorem part141_0 : Segment (row141.fastSlot terminal141) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part141_4 : Segment (row141.fastSlot terminal141) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part141_8 : Segment (row141.fastSlot terminal141) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part141_12 : Segment (row141.fastSlot terminal141) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part141_16 : Segment (row141.fastSlot terminal141) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part141_20 : Segment (row141.fastSlot terminal141) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part141_24 : Segment (row141.fastSlot terminal141) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part141_28 : Segment (row141.fastSlot terminal141) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part141_32 : Segment (row141.fastSlot terminal141) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part141_36 : Segment (row141.fastSlot terminal141) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part141_40 : Segment (row141.fastSlot terminal141) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part141_44 : Segment (row141.fastSlot terminal141) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part141_48 : Segment (row141.fastSlot terminal141) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part141_52 : Segment (row141.fastSlot terminal141) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part141_56 : Segment (row141.fastSlot terminal141) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part141_60 : Segment (row141.fastSlot terminal141) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay141 : row141.run terminal141 = true :=
  row141.run_of_fast_segment (by decide) terminal141 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part141_0 part141_4) (combine part141_8 part141_12)) (combine (combine part141_16 part141_20) (combine part141_24 part141_28))) (combine (combine (combine part141_32 part141_36) (combine part141_40 part141_44)) (combine (combine part141_48 part141_52) (combine part141_56 part141_60))))

end Levine.RankThreeLowCharts
