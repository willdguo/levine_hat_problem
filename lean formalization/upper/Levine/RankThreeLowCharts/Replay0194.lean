import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data12
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal194 (_ : Nat) (s : List Nat) := index194.lookupStars (RankThreeLowData.stars 194) s

theorem tags194 : row194.agrees = true := by kernel_check_true

private theorem part194_0 : Segment (row194.fastSlot terminal194) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part194_4 : Segment (row194.fastSlot terminal194) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part194_8 : Segment (row194.fastSlot terminal194) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part194_12 : Segment (row194.fastSlot terminal194) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part194_16 : Segment (row194.fastSlot terminal194) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part194_20 : Segment (row194.fastSlot terminal194) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part194_24 : Segment (row194.fastSlot terminal194) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part194_28 : Segment (row194.fastSlot terminal194) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part194_32 : Segment (row194.fastSlot terminal194) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part194_36 : Segment (row194.fastSlot terminal194) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part194_40 : Segment (row194.fastSlot terminal194) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part194_44 : Segment (row194.fastSlot terminal194) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part194_48 : Segment (row194.fastSlot terminal194) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part194_52 : Segment (row194.fastSlot terminal194) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part194_56 : Segment (row194.fastSlot terminal194) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part194_60 : Segment (row194.fastSlot terminal194) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay194 : row194.run terminal194 = true :=
  row194.run_of_fast_segment (by decide) terminal194 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part194_0 part194_4) (combine part194_8 part194_12)) (combine (combine part194_16 part194_20) (combine part194_24 part194_28))) (combine (combine (combine part194_32 part194_36) (combine part194_40 part194_44)) (combine (combine part194_48 part194_52) (combine part194_56 part194_60))))

end Levine.RankThreeLowCharts
