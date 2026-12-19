import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data39
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal781 (_ : Nat) (s : List Nat) := index781.lookupStars (RankThreeLowData.stars 781) s

theorem tags781 : row781.agrees = true := by kernel_check_true

private theorem part781_0 : Segment (row781.fastSlot terminal781) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part781_4 : Segment (row781.fastSlot terminal781) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part781_8 : Segment (row781.fastSlot terminal781) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part781_12 : Segment (row781.fastSlot terminal781) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part781_16 : Segment (row781.fastSlot terminal781) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part781_20 : Segment (row781.fastSlot terminal781) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part781_24 : Segment (row781.fastSlot terminal781) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part781_28 : Segment (row781.fastSlot terminal781) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part781_32 : Segment (row781.fastSlot terminal781) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part781_36 : Segment (row781.fastSlot terminal781) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part781_40 : Segment (row781.fastSlot terminal781) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part781_44 : Segment (row781.fastSlot terminal781) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part781_48 : Segment (row781.fastSlot terminal781) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part781_52 : Segment (row781.fastSlot terminal781) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part781_56 : Segment (row781.fastSlot terminal781) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part781_60 : Segment (row781.fastSlot terminal781) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay781 : row781.run terminal781 = true :=
  row781.run_of_fast_segment (by decide) terminal781 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part781_0 part781_4) (combine part781_8 part781_12)) (combine (combine part781_16 part781_20) (combine part781_24 part781_28))) (combine (combine (combine part781_32 part781_36) (combine part781_40 part781_44)) (combine (combine part781_48 part781_52) (combine part781_56 part781_60))))

end Levine.RankThreeLowCharts
