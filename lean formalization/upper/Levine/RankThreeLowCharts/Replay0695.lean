import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data38
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal695 (_ : Nat) (s : List Nat) := index695.lookupStars (RankThreeLowData.stars 695) s

theorem tags695 : row695.agrees = true := by kernel_check_true

private theorem part695_0 : Segment (row695.fastSlot terminal695) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part695_4 : Segment (row695.fastSlot terminal695) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part695_8 : Segment (row695.fastSlot terminal695) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part695_12 : Segment (row695.fastSlot terminal695) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part695_16 : Segment (row695.fastSlot terminal695) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part695_20 : Segment (row695.fastSlot terminal695) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part695_24 : Segment (row695.fastSlot terminal695) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part695_28 : Segment (row695.fastSlot terminal695) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part695_32 : Segment (row695.fastSlot terminal695) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part695_36 : Segment (row695.fastSlot terminal695) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part695_40 : Segment (row695.fastSlot terminal695) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part695_44 : Segment (row695.fastSlot terminal695) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part695_48 : Segment (row695.fastSlot terminal695) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part695_52 : Segment (row695.fastSlot terminal695) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part695_56 : Segment (row695.fastSlot terminal695) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part695_60 : Segment (row695.fastSlot terminal695) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay695 : row695.run terminal695 = true :=
  row695.run_of_fast_segment (by decide) terminal695 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part695_0 part695_4) (combine part695_8 part695_12)) (combine (combine part695_16 part695_20) (combine part695_24 part695_28))) (combine (combine (combine part695_32 part695_36) (combine part695_40 part695_44)) (combine (combine part695_48 part695_52) (combine part695_56 part695_60))))

end Levine.RankThreeLowCharts
