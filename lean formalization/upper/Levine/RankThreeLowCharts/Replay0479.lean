import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data28
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal479 (_ : Nat) (s : List Nat) := index479.lookupStars (RankThreeLowData.stars 479) s

theorem tags479 : row479.agrees = true := by kernel_check_true

private theorem part479_0 : Segment (row479.fastSlot terminal479) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part479_4 : Segment (row479.fastSlot terminal479) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part479_8 : Segment (row479.fastSlot terminal479) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part479_12 : Segment (row479.fastSlot terminal479) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part479_16 : Segment (row479.fastSlot terminal479) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part479_20 : Segment (row479.fastSlot terminal479) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part479_24 : Segment (row479.fastSlot terminal479) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part479_28 : Segment (row479.fastSlot terminal479) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part479_32 : Segment (row479.fastSlot terminal479) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part479_36 : Segment (row479.fastSlot terminal479) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part479_40 : Segment (row479.fastSlot terminal479) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part479_44 : Segment (row479.fastSlot terminal479) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part479_48 : Segment (row479.fastSlot terminal479) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part479_52 : Segment (row479.fastSlot terminal479) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part479_56 : Segment (row479.fastSlot terminal479) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part479_60 : Segment (row479.fastSlot terminal479) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay479 : row479.run terminal479 = true :=
  row479.run_of_fast_segment (by decide) terminal479 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part479_0 part479_4) (combine part479_8 part479_12)) (combine (combine part479_16 part479_20) (combine part479_24 part479_28))) (combine (combine (combine part479_32 part479_36) (combine part479_40 part479_44)) (combine (combine part479_48 part479_52) (combine part479_56 part479_60))))

end Levine.RankThreeLowCharts
