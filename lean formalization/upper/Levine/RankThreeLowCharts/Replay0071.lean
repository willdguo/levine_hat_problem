import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data04
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal71 (_ : Nat) (s : List Nat) := index71.lookupStars (RankThreeLowData.stars 71) s

theorem tags71 : row71.agrees = true := by kernel_check_true

private theorem part71_0 : Segment (row71.fastSlot terminal71) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part71_4 : Segment (row71.fastSlot terminal71) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part71_8 : Segment (row71.fastSlot terminal71) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part71_12 : Segment (row71.fastSlot terminal71) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part71_16 : Segment (row71.fastSlot terminal71) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part71_20 : Segment (row71.fastSlot terminal71) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part71_24 : Segment (row71.fastSlot terminal71) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part71_28 : Segment (row71.fastSlot terminal71) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part71_32 : Segment (row71.fastSlot terminal71) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part71_36 : Segment (row71.fastSlot terminal71) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part71_40 : Segment (row71.fastSlot terminal71) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part71_44 : Segment (row71.fastSlot terminal71) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part71_48 : Segment (row71.fastSlot terminal71) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part71_52 : Segment (row71.fastSlot terminal71) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part71_56 : Segment (row71.fastSlot terminal71) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part71_60 : Segment (row71.fastSlot terminal71) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay71 : row71.run terminal71 = true :=
  row71.run_of_fast_segment (by decide) terminal71 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part71_0 part71_4) (combine part71_8 part71_12)) (combine (combine part71_16 part71_20) (combine part71_24 part71_28))) (combine (combine (combine part71_32 part71_36) (combine part71_40 part71_44)) (combine (combine part71_48 part71_52) (combine part71_56 part71_60))))

end Levine.RankThreeLowCharts
