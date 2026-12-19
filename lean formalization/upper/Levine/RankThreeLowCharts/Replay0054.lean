import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data03
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal54 (_ : Nat) (s : List Nat) := index54.lookupStars (RankThreeLowData.stars 54) s

theorem tags54 : row54.agrees = true := by kernel_check_true

private theorem part54_0 : Segment (row54.fastSlot terminal54) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part54_4 : Segment (row54.fastSlot terminal54) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part54_8 : Segment (row54.fastSlot terminal54) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part54_12 : Segment (row54.fastSlot terminal54) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part54_16 : Segment (row54.fastSlot terminal54) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part54_20 : Segment (row54.fastSlot terminal54) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part54_24 : Segment (row54.fastSlot terminal54) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part54_28 : Segment (row54.fastSlot terminal54) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part54_32 : Segment (row54.fastSlot terminal54) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part54_36 : Segment (row54.fastSlot terminal54) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part54_40 : Segment (row54.fastSlot terminal54) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part54_44 : Segment (row54.fastSlot terminal54) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part54_48 : Segment (row54.fastSlot terminal54) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part54_52 : Segment (row54.fastSlot terminal54) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part54_56 : Segment (row54.fastSlot terminal54) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part54_60 : Segment (row54.fastSlot terminal54) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay54 : row54.run terminal54 = true :=
  row54.run_of_fast_segment (by decide) terminal54 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part54_0 part54_4) (combine part54_8 part54_12)) (combine (combine part54_16 part54_20) (combine part54_24 part54_28))) (combine (combine (combine part54_32 part54_36) (combine part54_40 part54_44)) (combine (combine part54_48 part54_52) (combine part54_56 part54_60))))

end Levine.RankThreeLowCharts
