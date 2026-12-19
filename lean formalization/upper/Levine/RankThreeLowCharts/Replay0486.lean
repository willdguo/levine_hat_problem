import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data28
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal486 (_ : Nat) (s : List Nat) := index486.lookupStars (RankThreeLowData.stars 486) s

theorem tags486 : row486.agrees = true := by kernel_check_true

private theorem part486_0 : Segment (row486.fastSlot terminal486) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part486_4 : Segment (row486.fastSlot terminal486) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part486_8 : Segment (row486.fastSlot terminal486) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part486_12 : Segment (row486.fastSlot terminal486) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part486_16 : Segment (row486.fastSlot terminal486) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part486_20 : Segment (row486.fastSlot terminal486) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part486_24 : Segment (row486.fastSlot terminal486) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part486_28 : Segment (row486.fastSlot terminal486) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part486_32 : Segment (row486.fastSlot terminal486) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part486_36 : Segment (row486.fastSlot terminal486) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part486_40 : Segment (row486.fastSlot terminal486) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part486_44 : Segment (row486.fastSlot terminal486) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part486_48 : Segment (row486.fastSlot terminal486) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part486_52 : Segment (row486.fastSlot terminal486) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part486_56 : Segment (row486.fastSlot terminal486) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part486_60 : Segment (row486.fastSlot terminal486) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay486 : row486.run terminal486 = true :=
  row486.run_of_fast_segment (by decide) terminal486 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part486_0 part486_4) (combine part486_8 part486_12)) (combine (combine part486_16 part486_20) (combine part486_24 part486_28))) (combine (combine (combine part486_32 part486_36) (combine part486_40 part486_44)) (combine (combine part486_48 part486_52) (combine part486_56 part486_60))))

end Levine.RankThreeLowCharts
