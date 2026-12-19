import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data34
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal592 (_ : Nat) (s : List Nat) := index592.lookupStars (RankThreeLowData.stars 592) s

theorem tags592 : row592.agrees = true := by kernel_check_true

private theorem part592_0 : Segment (row592.fastSlot terminal592) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part592_4 : Segment (row592.fastSlot terminal592) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part592_8 : Segment (row592.fastSlot terminal592) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part592_12 : Segment (row592.fastSlot terminal592) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part592_16 : Segment (row592.fastSlot terminal592) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part592_20 : Segment (row592.fastSlot terminal592) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part592_24 : Segment (row592.fastSlot terminal592) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part592_28 : Segment (row592.fastSlot terminal592) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part592_32 : Segment (row592.fastSlot terminal592) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part592_36 : Segment (row592.fastSlot terminal592) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part592_40 : Segment (row592.fastSlot terminal592) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part592_44 : Segment (row592.fastSlot terminal592) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part592_48 : Segment (row592.fastSlot terminal592) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part592_52 : Segment (row592.fastSlot terminal592) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part592_56 : Segment (row592.fastSlot terminal592) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part592_60 : Segment (row592.fastSlot terminal592) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay592 : row592.run terminal592 = true :=
  row592.run_of_fast_segment (by decide) terminal592 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part592_0 part592_4) (combine part592_8 part592_12)) (combine (combine part592_16 part592_20) (combine part592_24 part592_28))) (combine (combine (combine part592_32 part592_36) (combine part592_40 part592_44)) (combine (combine part592_48 part592_52) (combine part592_56 part592_60))))

end Levine.RankThreeLowCharts
