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

def terminal97 (_ : Nat) (s : List Nat) := index97.lookupStars (RankThreeLowData.stars 97) s

theorem tags97 : row97.agrees = true := by kernel_check_true

private theorem part97_0 : Segment (row97.fastSlot terminal97) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part97_4 : Segment (row97.fastSlot terminal97) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part97_8 : Segment (row97.fastSlot terminal97) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part97_12 : Segment (row97.fastSlot terminal97) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part97_16 : Segment (row97.fastSlot terminal97) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part97_20 : Segment (row97.fastSlot terminal97) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part97_24 : Segment (row97.fastSlot terminal97) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part97_28 : Segment (row97.fastSlot terminal97) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part97_32 : Segment (row97.fastSlot terminal97) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part97_36 : Segment (row97.fastSlot terminal97) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part97_40 : Segment (row97.fastSlot terminal97) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part97_44 : Segment (row97.fastSlot terminal97) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part97_48 : Segment (row97.fastSlot terminal97) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part97_52 : Segment (row97.fastSlot terminal97) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part97_56 : Segment (row97.fastSlot terminal97) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part97_60 : Segment (row97.fastSlot terminal97) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay97 : row97.run terminal97 = true :=
  row97.run_of_fast_segment (by decide) terminal97 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part97_0 part97_4) (combine part97_8 part97_12)) (combine (combine part97_16 part97_20) (combine part97_24 part97_28))) (combine (combine (combine part97_32 part97_36) (combine part97_40 part97_44)) (combine (combine part97_48 part97_52) (combine part97_56 part97_60))))

end Levine.RankThreeLowCharts
