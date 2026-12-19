import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data37
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal657 (_ : Nat) (s : List Nat) := index657.lookupStars (RankThreeLowData.stars 657) s

theorem tags657 : row657.agrees = true := by kernel_check_true

private theorem part657_0 : Segment (row657.fastSlot terminal657) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part657_4 : Segment (row657.fastSlot terminal657) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part657_8 : Segment (row657.fastSlot terminal657) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part657_12 : Segment (row657.fastSlot terminal657) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part657_16 : Segment (row657.fastSlot terminal657) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part657_20 : Segment (row657.fastSlot terminal657) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part657_24 : Segment (row657.fastSlot terminal657) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part657_28 : Segment (row657.fastSlot terminal657) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part657_32 : Segment (row657.fastSlot terminal657) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part657_36 : Segment (row657.fastSlot terminal657) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part657_40 : Segment (row657.fastSlot terminal657) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part657_44 : Segment (row657.fastSlot terminal657) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part657_48 : Segment (row657.fastSlot terminal657) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part657_52 : Segment (row657.fastSlot terminal657) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part657_56 : Segment (row657.fastSlot terminal657) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part657_60 : Segment (row657.fastSlot terminal657) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay657 : row657.run terminal657 = true :=
  row657.run_of_fast_segment (by decide) terminal657 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part657_0 part657_4) (combine part657_8 part657_12)) (combine (combine part657_16 part657_20) (combine part657_24 part657_28))) (combine (combine (combine part657_32 part657_36) (combine part657_40 part657_44)) (combine (combine part657_48 part657_52) (combine part657_56 part657_60))))

end Levine.RankThreeLowCharts
