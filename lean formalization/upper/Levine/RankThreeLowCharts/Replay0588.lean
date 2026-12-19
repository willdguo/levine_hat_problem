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

def terminal588 (_ : Nat) (s : List Nat) := index588.lookupStars (RankThreeLowData.stars 588) s

theorem tags588 : row588.agrees = true := by kernel_check_true

private theorem part588_0 : Segment (row588.fastSlot terminal588) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part588_4 : Segment (row588.fastSlot terminal588) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part588_8 : Segment (row588.fastSlot terminal588) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part588_12 : Segment (row588.fastSlot terminal588) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part588_16 : Segment (row588.fastSlot terminal588) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part588_20 : Segment (row588.fastSlot terminal588) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part588_24 : Segment (row588.fastSlot terminal588) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part588_28 : Segment (row588.fastSlot terminal588) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part588_32 : Segment (row588.fastSlot terminal588) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part588_36 : Segment (row588.fastSlot terminal588) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part588_40 : Segment (row588.fastSlot terminal588) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part588_44 : Segment (row588.fastSlot terminal588) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part588_48 : Segment (row588.fastSlot terminal588) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part588_52 : Segment (row588.fastSlot terminal588) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part588_56 : Segment (row588.fastSlot terminal588) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part588_60 : Segment (row588.fastSlot terminal588) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay588 : row588.run terminal588 = true :=
  row588.run_of_fast_segment (by decide) terminal588 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part588_0 part588_4) (combine part588_8 part588_12)) (combine (combine part588_16 part588_20) (combine part588_24 part588_28))) (combine (combine (combine part588_32 part588_36) (combine part588_40 part588_44)) (combine (combine part588_48 part588_52) (combine part588_56 part588_60))))

end Levine.RankThreeLowCharts
