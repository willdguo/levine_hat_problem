import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data23
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal395 (_ : Nat) (s : List Nat) := index395.lookupStars (RankThreeLowData.stars 395) s

theorem tags395 : row395.agrees = true := by kernel_check_true

private theorem part395_0 : Segment (row395.fastSlot terminal395) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part395_4 : Segment (row395.fastSlot terminal395) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part395_8 : Segment (row395.fastSlot terminal395) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part395_12 : Segment (row395.fastSlot terminal395) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part395_16 : Segment (row395.fastSlot terminal395) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part395_20 : Segment (row395.fastSlot terminal395) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part395_24 : Segment (row395.fastSlot terminal395) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part395_28 : Segment (row395.fastSlot terminal395) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part395_32 : Segment (row395.fastSlot terminal395) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part395_36 : Segment (row395.fastSlot terminal395) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part395_40 : Segment (row395.fastSlot terminal395) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part395_44 : Segment (row395.fastSlot terminal395) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part395_48 : Segment (row395.fastSlot terminal395) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part395_52 : Segment (row395.fastSlot terminal395) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part395_56 : Segment (row395.fastSlot terminal395) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part395_60 : Segment (row395.fastSlot terminal395) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay395 : row395.run terminal395 = true :=
  row395.run_of_fast_segment (by decide) terminal395 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part395_0 part395_4) (combine part395_8 part395_12)) (combine (combine part395_16 part395_20) (combine part395_24 part395_28))) (combine (combine (combine part395_32 part395_36) (combine part395_40 part395_44)) (combine (combine part395_48 part395_52) (combine part395_56 part395_60))))

end Levine.RankThreeLowCharts
