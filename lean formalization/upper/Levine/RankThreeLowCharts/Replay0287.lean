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

def terminal287 (_ : Nat) (s : List Nat) := index287.lookupStars (RankThreeLowData.stars 287) s

theorem tags287 : row287.agrees = true := by kernel_check_true

private theorem part287_0 : Segment (row287.fastSlot terminal287) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part287_4 : Segment (row287.fastSlot terminal287) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part287_8 : Segment (row287.fastSlot terminal287) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part287_12 : Segment (row287.fastSlot terminal287) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part287_16 : Segment (row287.fastSlot terminal287) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part287_20 : Segment (row287.fastSlot terminal287) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part287_24 : Segment (row287.fastSlot terminal287) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part287_28 : Segment (row287.fastSlot terminal287) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part287_32 : Segment (row287.fastSlot terminal287) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part287_36 : Segment (row287.fastSlot terminal287) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part287_40 : Segment (row287.fastSlot terminal287) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part287_44 : Segment (row287.fastSlot terminal287) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part287_48 : Segment (row287.fastSlot terminal287) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part287_52 : Segment (row287.fastSlot terminal287) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part287_56 : Segment (row287.fastSlot terminal287) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part287_60 : Segment (row287.fastSlot terminal287) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay287 : row287.run terminal287 = true :=
  row287.run_of_fast_segment (by decide) terminal287 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part287_0 part287_4) (combine part287_8 part287_12)) (combine (combine part287_16 part287_20) (combine part287_24 part287_28))) (combine (combine (combine part287_32 part287_36) (combine part287_40 part287_44)) (combine (combine part287_48 part287_52) (combine part287_56 part287_60))))

end Levine.RankThreeLowCharts
