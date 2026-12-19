import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data22
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal377 (_ : Nat) (s : List Nat) := index377.lookupStars (RankThreeLowData.stars 377) s

theorem tags377 : row377.agrees = true := by kernel_check_true

private theorem part377_0 : Segment (row377.fastSlot terminal377) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part377_4 : Segment (row377.fastSlot terminal377) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part377_8 : Segment (row377.fastSlot terminal377) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part377_12 : Segment (row377.fastSlot terminal377) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part377_16 : Segment (row377.fastSlot terminal377) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part377_20 : Segment (row377.fastSlot terminal377) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part377_24 : Segment (row377.fastSlot terminal377) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part377_28 : Segment (row377.fastSlot terminal377) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part377_32 : Segment (row377.fastSlot terminal377) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part377_36 : Segment (row377.fastSlot terminal377) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part377_40 : Segment (row377.fastSlot terminal377) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part377_44 : Segment (row377.fastSlot terminal377) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part377_48 : Segment (row377.fastSlot terminal377) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part377_52 : Segment (row377.fastSlot terminal377) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part377_56 : Segment (row377.fastSlot terminal377) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part377_60 : Segment (row377.fastSlot terminal377) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay377 : row377.run terminal377 = true :=
  row377.run_of_fast_segment (by decide) terminal377 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part377_0 part377_4) (combine part377_8 part377_12)) (combine (combine part377_16 part377_20) (combine part377_24 part377_28))) (combine (combine (combine part377_32 part377_36) (combine part377_40 part377_44)) (combine (combine part377_48 part377_52) (combine part377_56 part377_60))))

end Levine.RankThreeLowCharts
