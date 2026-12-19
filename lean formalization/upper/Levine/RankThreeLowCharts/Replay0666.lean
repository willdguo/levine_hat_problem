import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data37
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal666 (_ : Nat) (s : List Nat) := index666.lookupStars (RankThreeLowData.stars 666) s

theorem tags666 : row666.agrees = true := by kernel_check_true

private theorem part666_0 : Segment (row666.fastSlot terminal666) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part666_4 : Segment (row666.fastSlot terminal666) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part666_8 : Segment (row666.fastSlot terminal666) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part666_12 : Segment (row666.fastSlot terminal666) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part666_16 : Segment (row666.fastSlot terminal666) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part666_20 : Segment (row666.fastSlot terminal666) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part666_24 : Segment (row666.fastSlot terminal666) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part666_28 : Segment (row666.fastSlot terminal666) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part666_32 : Segment (row666.fastSlot terminal666) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part666_36 : Segment (row666.fastSlot terminal666) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part666_40 : Segment (row666.fastSlot terminal666) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part666_44 : Segment (row666.fastSlot terminal666) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part666_48 : Segment (row666.fastSlot terminal666) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part666_52 : Segment (row666.fastSlot terminal666) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part666_56 : Segment (row666.fastSlot terminal666) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part666_60 : Segment (row666.fastSlot terminal666) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay666 : row666.run terminal666 = true :=
  row666.run_of_fast_segment (by decide) terminal666 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part666_0 part666_4) (combine part666_8 part666_12)) (combine (combine part666_16 part666_20) (combine part666_24 part666_28))) (combine (combine (combine part666_32 part666_36) (combine part666_40 part666_44)) (combine (combine part666_48 part666_52) (combine part666_56 part666_60))))

end Levine.RankThreeLowCharts
