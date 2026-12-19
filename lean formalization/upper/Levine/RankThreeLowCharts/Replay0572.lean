import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data33
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal572 (_ : Nat) (s : List Nat) := index572.lookupStars (RankThreeLowData.stars 572) s

theorem tags572 : row572.agrees = true := by kernel_check_true

private theorem part572_0 : Segment (row572.fastSlot terminal572) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part572_4 : Segment (row572.fastSlot terminal572) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part572_8 : Segment (row572.fastSlot terminal572) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part572_12 : Segment (row572.fastSlot terminal572) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part572_16 : Segment (row572.fastSlot terminal572) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part572_20 : Segment (row572.fastSlot terminal572) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part572_24 : Segment (row572.fastSlot terminal572) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part572_28 : Segment (row572.fastSlot terminal572) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part572_32 : Segment (row572.fastSlot terminal572) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part572_36 : Segment (row572.fastSlot terminal572) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part572_40 : Segment (row572.fastSlot terminal572) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part572_44 : Segment (row572.fastSlot terminal572) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part572_48 : Segment (row572.fastSlot terminal572) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part572_52 : Segment (row572.fastSlot terminal572) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part572_56 : Segment (row572.fastSlot terminal572) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part572_60 : Segment (row572.fastSlot terminal572) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay572 : row572.run terminal572 = true :=
  row572.run_of_fast_segment (by decide) terminal572 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part572_0 part572_4) (combine part572_8 part572_12)) (combine (combine part572_16 part572_20) (combine part572_24 part572_28))) (combine (combine (combine part572_32 part572_36) (combine part572_40 part572_44)) (combine (combine part572_48 part572_52) (combine part572_56 part572_60))))

end Levine.RankThreeLowCharts
