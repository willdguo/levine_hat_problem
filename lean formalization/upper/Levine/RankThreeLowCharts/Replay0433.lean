import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data25
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal433 (_ : Nat) (s : List Nat) := index433.lookupStars (RankThreeLowData.stars 433) s

theorem tags433 : row433.agrees = true := by kernel_check_true

private theorem part433_0 : Segment (row433.fastSlot terminal433) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part433_4 : Segment (row433.fastSlot terminal433) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part433_8 : Segment (row433.fastSlot terminal433) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part433_12 : Segment (row433.fastSlot terminal433) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part433_16 : Segment (row433.fastSlot terminal433) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part433_20 : Segment (row433.fastSlot terminal433) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part433_24 : Segment (row433.fastSlot terminal433) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part433_28 : Segment (row433.fastSlot terminal433) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part433_32 : Segment (row433.fastSlot terminal433) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part433_36 : Segment (row433.fastSlot terminal433) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part433_40 : Segment (row433.fastSlot terminal433) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part433_44 : Segment (row433.fastSlot terminal433) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part433_48 : Segment (row433.fastSlot terminal433) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part433_52 : Segment (row433.fastSlot terminal433) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part433_56 : Segment (row433.fastSlot terminal433) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part433_60 : Segment (row433.fastSlot terminal433) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay433 : row433.run terminal433 = true :=
  row433.run_of_fast_segment (by decide) terminal433 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part433_0 part433_4) (combine part433_8 part433_12)) (combine (combine part433_16 part433_20) (combine part433_24 part433_28))) (combine (combine (combine part433_32 part433_36) (combine part433_40 part433_44)) (combine (combine part433_48 part433_52) (combine part433_56 part433_60))))

end Levine.RankThreeLowCharts
