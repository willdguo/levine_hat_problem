import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data01
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal23 (_ : Nat) (s : List Nat) := index23.lookupStars (RankThreeLowData.stars 23) s

theorem tags23 : row23.agrees = true := by kernel_check_true

private theorem part23_0 : Segment (row23.fastSlot terminal23) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part23_4 : Segment (row23.fastSlot terminal23) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part23_8 : Segment (row23.fastSlot terminal23) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part23_12 : Segment (row23.fastSlot terminal23) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part23_16 : Segment (row23.fastSlot terminal23) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part23_20 : Segment (row23.fastSlot terminal23) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part23_24 : Segment (row23.fastSlot terminal23) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part23_28 : Segment (row23.fastSlot terminal23) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part23_32 : Segment (row23.fastSlot terminal23) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part23_36 : Segment (row23.fastSlot terminal23) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part23_40 : Segment (row23.fastSlot terminal23) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part23_44 : Segment (row23.fastSlot terminal23) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part23_48 : Segment (row23.fastSlot terminal23) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part23_52 : Segment (row23.fastSlot terminal23) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part23_56 : Segment (row23.fastSlot terminal23) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part23_60 : Segment (row23.fastSlot terminal23) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay23 : row23.run terminal23 = true :=
  row23.run_of_fast_segment (by decide) terminal23 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part23_0 part23_4) (combine part23_8 part23_12)) (combine (combine part23_16 part23_20) (combine part23_24 part23_28))) (combine (combine (combine part23_32 part23_36) (combine part23_40 part23_44)) (combine (combine part23_48 part23_52) (combine part23_56 part23_60))))

end Levine.RankThreeLowCharts
