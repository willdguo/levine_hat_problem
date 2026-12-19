import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data15
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal264 (_ : Nat) (s : List Nat) := index264.lookupStars (RankThreeLowData.stars 264) s

theorem tags264 : row264.agrees = true := by kernel_check_true

private theorem part264_0 : Segment (row264.fastSlot terminal264) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part264_4 : Segment (row264.fastSlot terminal264) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part264_8 : Segment (row264.fastSlot terminal264) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part264_12 : Segment (row264.fastSlot terminal264) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part264_16 : Segment (row264.fastSlot terminal264) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part264_20 : Segment (row264.fastSlot terminal264) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part264_24 : Segment (row264.fastSlot terminal264) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part264_28 : Segment (row264.fastSlot terminal264) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part264_32 : Segment (row264.fastSlot terminal264) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part264_36 : Segment (row264.fastSlot terminal264) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part264_40 : Segment (row264.fastSlot terminal264) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part264_44 : Segment (row264.fastSlot terminal264) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part264_48 : Segment (row264.fastSlot terminal264) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part264_52 : Segment (row264.fastSlot terminal264) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part264_56 : Segment (row264.fastSlot terminal264) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part264_60 : Segment (row264.fastSlot terminal264) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay264 : row264.run terminal264 = true :=
  row264.run_of_fast_segment (by decide) terminal264 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part264_0 part264_4) (combine part264_8 part264_12)) (combine (combine part264_16 part264_20) (combine part264_24 part264_28))) (combine (combine (combine part264_32 part264_36) (combine part264_40 part264_44)) (combine (combine part264_48 part264_52) (combine part264_56 part264_60))))

end Levine.RankThreeLowCharts
