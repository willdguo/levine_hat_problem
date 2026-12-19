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

def terminal57 (_ : Nat) (s : List Nat) := index57.lookupStars (RankThreeLowData.stars 57) s

theorem tags57 : row57.agrees = true := by kernel_check_true

private theorem part57_0 : Segment (row57.fastSlot terminal57) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part57_4 : Segment (row57.fastSlot terminal57) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part57_8 : Segment (row57.fastSlot terminal57) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part57_12 : Segment (row57.fastSlot terminal57) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part57_16 : Segment (row57.fastSlot terminal57) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part57_20 : Segment (row57.fastSlot terminal57) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part57_24 : Segment (row57.fastSlot terminal57) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part57_28 : Segment (row57.fastSlot terminal57) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part57_32 : Segment (row57.fastSlot terminal57) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part57_36 : Segment (row57.fastSlot terminal57) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part57_40 : Segment (row57.fastSlot terminal57) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part57_44 : Segment (row57.fastSlot terminal57) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part57_48 : Segment (row57.fastSlot terminal57) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part57_52 : Segment (row57.fastSlot terminal57) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part57_56 : Segment (row57.fastSlot terminal57) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part57_60 : Segment (row57.fastSlot terminal57) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay57 : row57.run terminal57 = true :=
  row57.run_of_fast_segment (by decide) terminal57 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part57_0 part57_4) (combine part57_8 part57_12)) (combine (combine part57_16 part57_20) (combine part57_24 part57_28))) (combine (combine (combine part57_32 part57_36) (combine part57_40 part57_44)) (combine (combine part57_48 part57_52) (combine part57_56 part57_60))))

end Levine.RankThreeLowCharts
