import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data22
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal370 (_ : Nat) (s : List Nat) := index370.lookupStars (RankThreeLowData.stars 370) s

theorem tags370 : row370.agrees = true := by kernel_check_true

private theorem part370_0 : Segment (row370.fastSlot terminal370) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part370_4 : Segment (row370.fastSlot terminal370) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part370_8 : Segment (row370.fastSlot terminal370) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part370_12 : Segment (row370.fastSlot terminal370) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part370_16 : Segment (row370.fastSlot terminal370) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part370_20 : Segment (row370.fastSlot terminal370) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part370_24 : Segment (row370.fastSlot terminal370) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part370_28 : Segment (row370.fastSlot terminal370) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part370_32 : Segment (row370.fastSlot terminal370) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part370_36 : Segment (row370.fastSlot terminal370) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part370_40 : Segment (row370.fastSlot terminal370) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part370_44 : Segment (row370.fastSlot terminal370) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part370_48 : Segment (row370.fastSlot terminal370) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part370_52 : Segment (row370.fastSlot terminal370) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part370_56 : Segment (row370.fastSlot terminal370) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part370_60 : Segment (row370.fastSlot terminal370) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay370 : row370.run terminal370 = true :=
  row370.run_of_fast_segment (by decide) terminal370 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part370_0 part370_4) (combine part370_8 part370_12)) (combine (combine part370_16 part370_20) (combine part370_24 part370_28))) (combine (combine (combine part370_32 part370_36) (combine part370_40 part370_44)) (combine (combine part370_48 part370_52) (combine part370_56 part370_60))))

end Levine.RankThreeLowCharts
