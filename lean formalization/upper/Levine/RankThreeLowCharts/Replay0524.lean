import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data31
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal524 (_ : Nat) (s : List Nat) := index524.lookupStars (RankThreeLowData.stars 524) s

theorem tags524 : row524.agrees = true := by kernel_check_true

private theorem part524_0 : Segment (row524.fastSlot terminal524) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part524_4 : Segment (row524.fastSlot terminal524) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part524_8 : Segment (row524.fastSlot terminal524) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part524_12 : Segment (row524.fastSlot terminal524) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part524_16 : Segment (row524.fastSlot terminal524) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part524_20 : Segment (row524.fastSlot terminal524) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part524_24 : Segment (row524.fastSlot terminal524) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part524_28 : Segment (row524.fastSlot terminal524) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part524_32 : Segment (row524.fastSlot terminal524) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part524_36 : Segment (row524.fastSlot terminal524) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part524_40 : Segment (row524.fastSlot terminal524) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part524_44 : Segment (row524.fastSlot terminal524) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part524_48 : Segment (row524.fastSlot terminal524) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part524_52 : Segment (row524.fastSlot terminal524) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part524_56 : Segment (row524.fastSlot terminal524) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part524_60 : Segment (row524.fastSlot terminal524) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay524 : row524.run terminal524 = true :=
  row524.run_of_fast_segment (by decide) terminal524 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part524_0 part524_4) (combine part524_8 part524_12)) (combine (combine part524_16 part524_20) (combine part524_24 part524_28))) (combine (combine (combine part524_32 part524_36) (combine part524_40 part524_44)) (combine (combine part524_48 part524_52) (combine part524_56 part524_60))))

end Levine.RankThreeLowCharts
