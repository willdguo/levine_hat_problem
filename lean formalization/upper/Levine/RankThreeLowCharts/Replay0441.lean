import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data26
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal441 (_ : Nat) (s : List Nat) := index441.lookupStars (RankThreeLowData.stars 441) s

theorem tags441 : row441.agrees = true := by kernel_check_true

private theorem part441_0 : Segment (row441.fastSlot terminal441) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part441_4 : Segment (row441.fastSlot terminal441) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part441_8 : Segment (row441.fastSlot terminal441) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part441_12 : Segment (row441.fastSlot terminal441) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part441_16 : Segment (row441.fastSlot terminal441) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part441_20 : Segment (row441.fastSlot terminal441) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part441_24 : Segment (row441.fastSlot terminal441) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part441_28 : Segment (row441.fastSlot terminal441) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part441_32 : Segment (row441.fastSlot terminal441) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part441_36 : Segment (row441.fastSlot terminal441) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part441_40 : Segment (row441.fastSlot terminal441) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part441_44 : Segment (row441.fastSlot terminal441) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part441_48 : Segment (row441.fastSlot terminal441) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part441_52 : Segment (row441.fastSlot terminal441) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part441_56 : Segment (row441.fastSlot terminal441) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part441_60 : Segment (row441.fastSlot terminal441) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay441 : row441.run terminal441 = true :=
  row441.run_of_fast_segment (by decide) terminal441 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part441_0 part441_4) (combine part441_8 part441_12)) (combine (combine part441_16 part441_20) (combine part441_24 part441_28))) (combine (combine (combine part441_32 part441_36) (combine part441_40 part441_44)) (combine (combine part441_48 part441_52) (combine part441_56 part441_60))))

end Levine.RankThreeLowCharts
