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

def terminal138 (_ : Nat) (s : List Nat) := index138.lookupStars (RankThreeLowData.stars 138) s

theorem tags138 : row138.agrees = true := by kernel_check_true

private theorem part138_0 : Segment (row138.fastSlot terminal138) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part138_4 : Segment (row138.fastSlot terminal138) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part138_8 : Segment (row138.fastSlot terminal138) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part138_12 : Segment (row138.fastSlot terminal138) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part138_16 : Segment (row138.fastSlot terminal138) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part138_20 : Segment (row138.fastSlot terminal138) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part138_24 : Segment (row138.fastSlot terminal138) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part138_28 : Segment (row138.fastSlot terminal138) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part138_32 : Segment (row138.fastSlot terminal138) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part138_36 : Segment (row138.fastSlot terminal138) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part138_40 : Segment (row138.fastSlot terminal138) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part138_44 : Segment (row138.fastSlot terminal138) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part138_48 : Segment (row138.fastSlot terminal138) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part138_52 : Segment (row138.fastSlot terminal138) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part138_56 : Segment (row138.fastSlot terminal138) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part138_60 : Segment (row138.fastSlot terminal138) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay138 : row138.run terminal138 = true :=
  row138.run_of_fast_segment (by decide) terminal138 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part138_0 part138_4) (combine part138_8 part138_12)) (combine (combine part138_16 part138_20) (combine part138_24 part138_28))) (combine (combine (combine part138_32 part138_36) (combine part138_40 part138_44)) (combine (combine part138_48 part138_52) (combine part138_56 part138_60))))

end Levine.RankThreeLowCharts
