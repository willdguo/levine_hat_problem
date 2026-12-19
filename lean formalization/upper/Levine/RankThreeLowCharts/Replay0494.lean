import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data29
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal494 (_ : Nat) (s : List Nat) := index494.lookupStars (RankThreeLowData.stars 494) s

theorem tags494 : row494.agrees = true := by kernel_check_true

private theorem part494_0 : Segment (row494.fastSlot terminal494) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part494_4 : Segment (row494.fastSlot terminal494) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part494_8 : Segment (row494.fastSlot terminal494) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part494_12 : Segment (row494.fastSlot terminal494) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part494_16 : Segment (row494.fastSlot terminal494) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part494_20 : Segment (row494.fastSlot terminal494) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part494_24 : Segment (row494.fastSlot terminal494) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part494_28 : Segment (row494.fastSlot terminal494) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part494_32 : Segment (row494.fastSlot terminal494) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part494_36 : Segment (row494.fastSlot terminal494) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part494_40 : Segment (row494.fastSlot terminal494) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part494_44 : Segment (row494.fastSlot terminal494) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part494_48 : Segment (row494.fastSlot terminal494) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part494_52 : Segment (row494.fastSlot terminal494) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part494_56 : Segment (row494.fastSlot terminal494) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part494_60 : Segment (row494.fastSlot terminal494) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay494 : row494.run terminal494 = true :=
  row494.run_of_fast_segment (by decide) terminal494 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part494_0 part494_4) (combine part494_8 part494_12)) (combine (combine part494_16 part494_20) (combine part494_24 part494_28))) (combine (combine (combine part494_32 part494_36) (combine part494_40 part494_44)) (combine (combine part494_48 part494_52) (combine part494_56 part494_60))))

end Levine.RankThreeLowCharts
