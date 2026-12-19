import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data17
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal306 (_ : Nat) (s : List Nat) := index306.lookupStars (RankThreeLowData.stars 306) s

theorem tags306 : row306.agrees = true := by kernel_check_true

private theorem part306_0 : Segment (row306.fastSlot terminal306) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part306_4 : Segment (row306.fastSlot terminal306) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part306_8 : Segment (row306.fastSlot terminal306) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part306_12 : Segment (row306.fastSlot terminal306) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part306_16 : Segment (row306.fastSlot terminal306) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part306_20 : Segment (row306.fastSlot terminal306) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part306_24 : Segment (row306.fastSlot terminal306) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part306_28 : Segment (row306.fastSlot terminal306) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part306_32 : Segment (row306.fastSlot terminal306) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part306_36 : Segment (row306.fastSlot terminal306) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part306_40 : Segment (row306.fastSlot terminal306) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part306_44 : Segment (row306.fastSlot terminal306) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part306_48 : Segment (row306.fastSlot terminal306) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part306_52 : Segment (row306.fastSlot terminal306) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part306_56 : Segment (row306.fastSlot terminal306) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part306_60 : Segment (row306.fastSlot terminal306) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay306 : row306.run terminal306 = true :=
  row306.run_of_fast_segment (by decide) terminal306 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part306_0 part306_4) (combine part306_8 part306_12)) (combine (combine part306_16 part306_20) (combine part306_24 part306_28))) (combine (combine (combine part306_32 part306_36) (combine part306_40 part306_44)) (combine (combine part306_48 part306_52) (combine part306_56 part306_60))))

end Levine.RankThreeLowCharts
