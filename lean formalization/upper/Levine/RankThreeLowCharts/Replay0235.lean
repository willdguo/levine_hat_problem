import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data13
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal235 (_ : Nat) (s : List Nat) := index235.lookupStars (RankThreeLowData.stars 235) s

theorem tags235 : row235.agrees = true := by kernel_check_true

private theorem part235_0 : Segment (row235.fastSlot terminal235) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part235_4 : Segment (row235.fastSlot terminal235) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part235_8 : Segment (row235.fastSlot terminal235) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part235_12 : Segment (row235.fastSlot terminal235) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part235_16 : Segment (row235.fastSlot terminal235) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part235_20 : Segment (row235.fastSlot terminal235) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part235_24 : Segment (row235.fastSlot terminal235) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part235_28 : Segment (row235.fastSlot terminal235) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part235_32 : Segment (row235.fastSlot terminal235) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part235_36 : Segment (row235.fastSlot terminal235) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part235_40 : Segment (row235.fastSlot terminal235) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part235_44 : Segment (row235.fastSlot terminal235) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part235_48 : Segment (row235.fastSlot terminal235) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part235_52 : Segment (row235.fastSlot terminal235) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part235_56 : Segment (row235.fastSlot terminal235) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part235_60 : Segment (row235.fastSlot terminal235) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay235 : row235.run terminal235 = true :=
  row235.run_of_fast_segment (by decide) terminal235 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part235_0 part235_4) (combine part235_8 part235_12)) (combine (combine part235_16 part235_20) (combine part235_24 part235_28))) (combine (combine (combine part235_32 part235_36) (combine part235_40 part235_44)) (combine (combine part235_48 part235_52) (combine part235_56 part235_60))))

end Levine.RankThreeLowCharts
