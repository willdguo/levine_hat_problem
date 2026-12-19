import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data05
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal72 (_ : Nat) (s : List Nat) := index72.lookupStars (RankThreeLowData.stars 72) s

theorem tags72 : row72.agrees = true := by kernel_check_true

private theorem part72_0 : Segment (row72.fastSlot terminal72) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part72_4 : Segment (row72.fastSlot terminal72) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part72_8 : Segment (row72.fastSlot terminal72) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part72_12 : Segment (row72.fastSlot terminal72) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part72_16 : Segment (row72.fastSlot terminal72) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part72_20 : Segment (row72.fastSlot terminal72) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part72_24 : Segment (row72.fastSlot terminal72) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part72_28 : Segment (row72.fastSlot terminal72) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part72_32 : Segment (row72.fastSlot terminal72) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part72_36 : Segment (row72.fastSlot terminal72) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part72_40 : Segment (row72.fastSlot terminal72) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part72_44 : Segment (row72.fastSlot terminal72) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part72_48 : Segment (row72.fastSlot terminal72) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part72_52 : Segment (row72.fastSlot terminal72) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part72_56 : Segment (row72.fastSlot terminal72) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part72_60 : Segment (row72.fastSlot terminal72) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay72 : row72.run terminal72 = true :=
  row72.run_of_fast_segment (by decide) terminal72 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part72_0 part72_4) (combine part72_8 part72_12)) (combine (combine part72_16 part72_20) (combine part72_24 part72_28))) (combine (combine (combine part72_32 part72_36) (combine part72_40 part72_44)) (combine (combine part72_48 part72_52) (combine part72_56 part72_60))))

end Levine.RankThreeLowCharts
