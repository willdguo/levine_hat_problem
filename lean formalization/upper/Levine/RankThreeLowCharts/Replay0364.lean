import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data21
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal364 (_ : Nat) (s : List Nat) := index364.lookupStars (RankThreeLowData.stars 364) s

theorem tags364 : row364.agrees = true := by kernel_check_true

private theorem part364_0 : Segment (row364.fastSlot terminal364) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part364_4 : Segment (row364.fastSlot terminal364) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part364_8 : Segment (row364.fastSlot terminal364) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part364_12 : Segment (row364.fastSlot terminal364) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part364_16 : Segment (row364.fastSlot terminal364) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part364_20 : Segment (row364.fastSlot terminal364) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part364_24 : Segment (row364.fastSlot terminal364) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part364_28 : Segment (row364.fastSlot terminal364) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part364_32 : Segment (row364.fastSlot terminal364) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part364_36 : Segment (row364.fastSlot terminal364) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part364_40 : Segment (row364.fastSlot terminal364) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part364_44 : Segment (row364.fastSlot terminal364) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part364_48 : Segment (row364.fastSlot terminal364) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part364_52 : Segment (row364.fastSlot terminal364) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part364_56 : Segment (row364.fastSlot terminal364) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part364_60 : Segment (row364.fastSlot terminal364) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay364 : row364.run terminal364 = true :=
  row364.run_of_fast_segment (by decide) terminal364 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part364_0 part364_4) (combine part364_8 part364_12)) (combine (combine part364_16 part364_20) (combine part364_24 part364_28))) (combine (combine (combine part364_32 part364_36) (combine part364_40 part364_44)) (combine (combine part364_48 part364_52) (combine part364_56 part364_60))))

end Levine.RankThreeLowCharts
