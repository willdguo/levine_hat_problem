import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data22
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal369 (_ : Nat) (s : List Nat) := index369.lookupStars (RankThreeLowData.stars 369) s

theorem tags369 : row369.agrees = true := by kernel_check_true

private theorem part369_0 : Segment (row369.fastSlot terminal369) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part369_4 : Segment (row369.fastSlot terminal369) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part369_8 : Segment (row369.fastSlot terminal369) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part369_12 : Segment (row369.fastSlot terminal369) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part369_16 : Segment (row369.fastSlot terminal369) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part369_20 : Segment (row369.fastSlot terminal369) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part369_24 : Segment (row369.fastSlot terminal369) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part369_28 : Segment (row369.fastSlot terminal369) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part369_32 : Segment (row369.fastSlot terminal369) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part369_36 : Segment (row369.fastSlot terminal369) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part369_40 : Segment (row369.fastSlot terminal369) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part369_44 : Segment (row369.fastSlot terminal369) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part369_48 : Segment (row369.fastSlot terminal369) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part369_52 : Segment (row369.fastSlot terminal369) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part369_56 : Segment (row369.fastSlot terminal369) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part369_60 : Segment (row369.fastSlot terminal369) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay369 : row369.run terminal369 = true :=
  row369.run_of_fast_segment (by decide) terminal369 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part369_0 part369_4) (combine part369_8 part369_12)) (combine (combine part369_16 part369_20) (combine part369_24 part369_28))) (combine (combine (combine part369_32 part369_36) (combine part369_40 part369_44)) (combine (combine part369_48 part369_52) (combine part369_56 part369_60))))

end Levine.RankThreeLowCharts
