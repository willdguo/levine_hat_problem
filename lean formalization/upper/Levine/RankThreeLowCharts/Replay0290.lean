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

def terminal290 (_ : Nat) (s : List Nat) := index290.lookupStars (RankThreeLowData.stars 290) s

theorem tags290 : row290.agrees = true := by kernel_check_true

private theorem part290_0 : Segment (row290.fastSlot terminal290) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part290_4 : Segment (row290.fastSlot terminal290) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part290_8 : Segment (row290.fastSlot terminal290) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part290_12 : Segment (row290.fastSlot terminal290) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part290_16 : Segment (row290.fastSlot terminal290) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part290_20 : Segment (row290.fastSlot terminal290) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part290_24 : Segment (row290.fastSlot terminal290) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part290_28 : Segment (row290.fastSlot terminal290) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part290_32 : Segment (row290.fastSlot terminal290) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part290_36 : Segment (row290.fastSlot terminal290) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part290_40 : Segment (row290.fastSlot terminal290) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part290_44 : Segment (row290.fastSlot terminal290) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part290_48 : Segment (row290.fastSlot terminal290) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part290_52 : Segment (row290.fastSlot terminal290) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part290_56 : Segment (row290.fastSlot terminal290) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part290_60 : Segment (row290.fastSlot terminal290) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay290 : row290.run terminal290 = true :=
  row290.run_of_fast_segment (by decide) terminal290 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part290_0 part290_4) (combine part290_8 part290_12)) (combine (combine part290_16 part290_20) (combine part290_24 part290_28))) (combine (combine (combine part290_32 part290_36) (combine part290_40 part290_44)) (combine (combine part290_48 part290_52) (combine part290_56 part290_60))))

end Levine.RankThreeLowCharts
