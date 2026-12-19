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

def terminal195 (_ : Nat) (s : List Nat) := index195.lookupStars (RankThreeLowData.stars 195) s

theorem tags195 : row195.agrees = true := by kernel_check_true

private theorem part195_0 : Segment (row195.fastSlot terminal195) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part195_4 : Segment (row195.fastSlot terminal195) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part195_8 : Segment (row195.fastSlot terminal195) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part195_12 : Segment (row195.fastSlot terminal195) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part195_16 : Segment (row195.fastSlot terminal195) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part195_20 : Segment (row195.fastSlot terminal195) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part195_24 : Segment (row195.fastSlot terminal195) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part195_28 : Segment (row195.fastSlot terminal195) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part195_32 : Segment (row195.fastSlot terminal195) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part195_36 : Segment (row195.fastSlot terminal195) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part195_40 : Segment (row195.fastSlot terminal195) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part195_44 : Segment (row195.fastSlot terminal195) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part195_48 : Segment (row195.fastSlot terminal195) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part195_52 : Segment (row195.fastSlot terminal195) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part195_56 : Segment (row195.fastSlot terminal195) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part195_60 : Segment (row195.fastSlot terminal195) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay195 : row195.run terminal195 = true :=
  row195.run_of_fast_segment (by decide) terminal195 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part195_0 part195_4) (combine part195_8 part195_12)) (combine (combine part195_16 part195_20) (combine part195_24 part195_28))) (combine (combine (combine part195_32 part195_36) (combine part195_40 part195_44)) (combine (combine part195_48 part195_52) (combine part195_56 part195_60))))

end Levine.RankThreeLowCharts
