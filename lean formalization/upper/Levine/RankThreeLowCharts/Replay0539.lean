import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data32
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal539 (_ : Nat) (s : List Nat) := index539.lookupStars (RankThreeLowData.stars 539) s

theorem tags539 : row539.agrees = true := by kernel_check_true

private theorem part539_0 : Segment (row539.fastSlot terminal539) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part539_4 : Segment (row539.fastSlot terminal539) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part539_8 : Segment (row539.fastSlot terminal539) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part539_12 : Segment (row539.fastSlot terminal539) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part539_16 : Segment (row539.fastSlot terminal539) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part539_20 : Segment (row539.fastSlot terminal539) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part539_24 : Segment (row539.fastSlot terminal539) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part539_28 : Segment (row539.fastSlot terminal539) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part539_32 : Segment (row539.fastSlot terminal539) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part539_36 : Segment (row539.fastSlot terminal539) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part539_40 : Segment (row539.fastSlot terminal539) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part539_44 : Segment (row539.fastSlot terminal539) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part539_48 : Segment (row539.fastSlot terminal539) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part539_52 : Segment (row539.fastSlot terminal539) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part539_56 : Segment (row539.fastSlot terminal539) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part539_60 : Segment (row539.fastSlot terminal539) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay539 : row539.run terminal539 = true :=
  row539.run_of_fast_segment (by decide) terminal539 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part539_0 part539_4) (combine part539_8 part539_12)) (combine (combine part539_16 part539_20) (combine part539_24 part539_28))) (combine (combine (combine part539_32 part539_36) (combine part539_40 part539_44)) (combine (combine part539_48 part539_52) (combine part539_56 part539_60))))

end Levine.RankThreeLowCharts
