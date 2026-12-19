import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data13
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal242 (_ : Nat) (s : List Nat) := index242.lookupStars (RankThreeLowData.stars 242) s

theorem tags242 : row242.agrees = true := by kernel_check_true

private theorem part242_0 : Segment (row242.fastSlot terminal242) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part242_4 : Segment (row242.fastSlot terminal242) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part242_8 : Segment (row242.fastSlot terminal242) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part242_12 : Segment (row242.fastSlot terminal242) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part242_16 : Segment (row242.fastSlot terminal242) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part242_20 : Segment (row242.fastSlot terminal242) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part242_24 : Segment (row242.fastSlot terminal242) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part242_28 : Segment (row242.fastSlot terminal242) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part242_32 : Segment (row242.fastSlot terminal242) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part242_36 : Segment (row242.fastSlot terminal242) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part242_40 : Segment (row242.fastSlot terminal242) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part242_44 : Segment (row242.fastSlot terminal242) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part242_48 : Segment (row242.fastSlot terminal242) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part242_52 : Segment (row242.fastSlot terminal242) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part242_56 : Segment (row242.fastSlot terminal242) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part242_60 : Segment (row242.fastSlot terminal242) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay242 : row242.run terminal242 = true :=
  row242.run_of_fast_segment (by decide) terminal242 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part242_0 part242_4) (combine part242_8 part242_12)) (combine (combine part242_16 part242_20) (combine part242_24 part242_28))) (combine (combine (combine part242_32 part242_36) (combine part242_40 part242_44)) (combine (combine part242_48 part242_52) (combine part242_56 part242_60))))

end Levine.RankThreeLowCharts
