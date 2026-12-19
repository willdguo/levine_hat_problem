import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data00
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal14 (_ : Nat) (s : List Nat) := index14.lookupStars (RankThreeLowData.stars 14) s

theorem tags14 : row14.agrees = true := by kernel_check_true

private theorem part14_0 : Segment (row14.fastSlot terminal14) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part14_4 : Segment (row14.fastSlot terminal14) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part14_8 : Segment (row14.fastSlot terminal14) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part14_12 : Segment (row14.fastSlot terminal14) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part14_16 : Segment (row14.fastSlot terminal14) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part14_20 : Segment (row14.fastSlot terminal14) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part14_24 : Segment (row14.fastSlot terminal14) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part14_28 : Segment (row14.fastSlot terminal14) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part14_32 : Segment (row14.fastSlot terminal14) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part14_36 : Segment (row14.fastSlot terminal14) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part14_40 : Segment (row14.fastSlot terminal14) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part14_44 : Segment (row14.fastSlot terminal14) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part14_48 : Segment (row14.fastSlot terminal14) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part14_52 : Segment (row14.fastSlot terminal14) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part14_56 : Segment (row14.fastSlot terminal14) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part14_60 : Segment (row14.fastSlot terminal14) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay14 : row14.run terminal14 = true :=
  row14.run_of_fast_segment (by decide) terminal14 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part14_0 part14_4) (combine part14_8 part14_12)) (combine (combine part14_16 part14_20) (combine part14_24 part14_28))) (combine (combine (combine part14_32 part14_36) (combine part14_40 part14_44)) (combine (combine part14_48 part14_52) (combine part14_56 part14_60))))

end Levine.RankThreeLowCharts
