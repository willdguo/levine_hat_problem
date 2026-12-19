import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data39
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal778 (_ : Nat) (s : List Nat) := index778.lookupStars (RankThreeLowData.stars 778) s

theorem tags778 : row778.agrees = true := by kernel_check_true

private theorem part778_0 : Segment (row778.fastSlot terminal778) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part778_4 : Segment (row778.fastSlot terminal778) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part778_8 : Segment (row778.fastSlot terminal778) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part778_12 : Segment (row778.fastSlot terminal778) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part778_16 : Segment (row778.fastSlot terminal778) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part778_20 : Segment (row778.fastSlot terminal778) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part778_24 : Segment (row778.fastSlot terminal778) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part778_28 : Segment (row778.fastSlot terminal778) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part778_32 : Segment (row778.fastSlot terminal778) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part778_36 : Segment (row778.fastSlot terminal778) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part778_40 : Segment (row778.fastSlot terminal778) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part778_44 : Segment (row778.fastSlot terminal778) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part778_48 : Segment (row778.fastSlot terminal778) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part778_52 : Segment (row778.fastSlot terminal778) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part778_56 : Segment (row778.fastSlot terminal778) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part778_60 : Segment (row778.fastSlot terminal778) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay778 : row778.run terminal778 = true :=
  row778.run_of_fast_segment (by decide) terminal778 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part778_0 part778_4) (combine part778_8 part778_12)) (combine (combine part778_16 part778_20) (combine part778_24 part778_28))) (combine (combine (combine part778_32 part778_36) (combine part778_40 part778_44)) (combine (combine part778_48 part778_52) (combine part778_56 part778_60))))

end Levine.RankThreeLowCharts
