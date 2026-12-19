import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data16
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal284 (_ : Nat) (s : List Nat) := index284.lookupStars (RankThreeLowData.stars 284) s

theorem tags284 : row284.agrees = true := by kernel_check_true

private theorem part284_0 : Segment (row284.fastSlot terminal284) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part284_4 : Segment (row284.fastSlot terminal284) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part284_8 : Segment (row284.fastSlot terminal284) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part284_12 : Segment (row284.fastSlot terminal284) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part284_16 : Segment (row284.fastSlot terminal284) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part284_20 : Segment (row284.fastSlot terminal284) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part284_24 : Segment (row284.fastSlot terminal284) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part284_28 : Segment (row284.fastSlot terminal284) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part284_32 : Segment (row284.fastSlot terminal284) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part284_36 : Segment (row284.fastSlot terminal284) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part284_40 : Segment (row284.fastSlot terminal284) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part284_44 : Segment (row284.fastSlot terminal284) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part284_48 : Segment (row284.fastSlot terminal284) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part284_52 : Segment (row284.fastSlot terminal284) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part284_56 : Segment (row284.fastSlot terminal284) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part284_60 : Segment (row284.fastSlot terminal284) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay284 : row284.run terminal284 = true :=
  row284.run_of_fast_segment (by decide) terminal284 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part284_0 part284_4) (combine part284_8 part284_12)) (combine (combine part284_16 part284_20) (combine part284_24 part284_28))) (combine (combine (combine part284_32 part284_36) (combine part284_40 part284_44)) (combine (combine part284_48 part284_52) (combine part284_56 part284_60))))

end Levine.RankThreeLowCharts
