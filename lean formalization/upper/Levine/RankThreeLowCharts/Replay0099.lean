import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data07
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal99 (_ : Nat) (s : List Nat) := index99.lookupStars (RankThreeLowData.stars 99) s

theorem tags99 : row99.agrees = true := by kernel_check_true

private theorem part99_0 : Segment (row99.fastSlot terminal99) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part99_4 : Segment (row99.fastSlot terminal99) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part99_8 : Segment (row99.fastSlot terminal99) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part99_12 : Segment (row99.fastSlot terminal99) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part99_16 : Segment (row99.fastSlot terminal99) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part99_20 : Segment (row99.fastSlot terminal99) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part99_24 : Segment (row99.fastSlot terminal99) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part99_28 : Segment (row99.fastSlot terminal99) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part99_32 : Segment (row99.fastSlot terminal99) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part99_36 : Segment (row99.fastSlot terminal99) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part99_40 : Segment (row99.fastSlot terminal99) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part99_44 : Segment (row99.fastSlot terminal99) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part99_48 : Segment (row99.fastSlot terminal99) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part99_52 : Segment (row99.fastSlot terminal99) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part99_56 : Segment (row99.fastSlot terminal99) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part99_60 : Segment (row99.fastSlot terminal99) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay99 : row99.run terminal99 = true :=
  row99.run_of_fast_segment (by decide) terminal99 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part99_0 part99_4) (combine part99_8 part99_12)) (combine (combine part99_16 part99_20) (combine part99_24 part99_28))) (combine (combine (combine part99_32 part99_36) (combine part99_40 part99_44)) (combine (combine part99_48 part99_52) (combine part99_56 part99_60))))

end Levine.RankThreeLowCharts
