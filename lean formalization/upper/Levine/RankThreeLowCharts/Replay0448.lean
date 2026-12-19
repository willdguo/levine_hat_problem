import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data26
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal448 (_ : Nat) (s : List Nat) := index448.lookupStars (RankThreeLowData.stars 448) s

theorem tags448 : row448.agrees = true := by kernel_check_true

private theorem part448_0 : Segment (row448.fastSlot terminal448) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part448_4 : Segment (row448.fastSlot terminal448) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part448_8 : Segment (row448.fastSlot terminal448) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part448_12 : Segment (row448.fastSlot terminal448) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part448_16 : Segment (row448.fastSlot terminal448) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part448_20 : Segment (row448.fastSlot terminal448) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part448_24 : Segment (row448.fastSlot terminal448) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part448_28 : Segment (row448.fastSlot terminal448) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part448_32 : Segment (row448.fastSlot terminal448) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part448_36 : Segment (row448.fastSlot terminal448) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part448_40 : Segment (row448.fastSlot terminal448) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part448_44 : Segment (row448.fastSlot terminal448) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part448_48 : Segment (row448.fastSlot terminal448) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part448_52 : Segment (row448.fastSlot terminal448) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part448_56 : Segment (row448.fastSlot terminal448) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part448_60 : Segment (row448.fastSlot terminal448) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay448 : row448.run terminal448 = true :=
  row448.run_of_fast_segment (by decide) terminal448 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part448_0 part448_4) (combine part448_8 part448_12)) (combine (combine part448_16 part448_20) (combine part448_24 part448_28))) (combine (combine (combine part448_32 part448_36) (combine part448_40 part448_44)) (combine (combine part448_48 part448_52) (combine part448_56 part448_60))))

end Levine.RankThreeLowCharts
