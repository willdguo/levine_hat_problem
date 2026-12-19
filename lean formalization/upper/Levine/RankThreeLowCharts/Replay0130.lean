import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data09
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal130 (_ : Nat) (s : List Nat) := index130.lookupStars (RankThreeLowData.stars 130) s

theorem tags130 : row130.agrees = true := by kernel_check_true

private theorem part130_0 : Segment (row130.fastSlot terminal130) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part130_4 : Segment (row130.fastSlot terminal130) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part130_8 : Segment (row130.fastSlot terminal130) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part130_12 : Segment (row130.fastSlot terminal130) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part130_16 : Segment (row130.fastSlot terminal130) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part130_20 : Segment (row130.fastSlot terminal130) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part130_24 : Segment (row130.fastSlot terminal130) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part130_28 : Segment (row130.fastSlot terminal130) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part130_32 : Segment (row130.fastSlot terminal130) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part130_36 : Segment (row130.fastSlot terminal130) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part130_40 : Segment (row130.fastSlot terminal130) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part130_44 : Segment (row130.fastSlot terminal130) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part130_48 : Segment (row130.fastSlot terminal130) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part130_52 : Segment (row130.fastSlot terminal130) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part130_56 : Segment (row130.fastSlot terminal130) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part130_60 : Segment (row130.fastSlot terminal130) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay130 : row130.run terminal130 = true :=
  row130.run_of_fast_segment (by decide) terminal130 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part130_0 part130_4) (combine part130_8 part130_12)) (combine (combine part130_16 part130_20) (combine part130_24 part130_28))) (combine (combine (combine part130_32 part130_36) (combine part130_40 part130_44)) (combine (combine part130_48 part130_52) (combine part130_56 part130_60))))

end Levine.RankThreeLowCharts
