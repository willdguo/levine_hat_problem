import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data05
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal77 (_ : Nat) (s : List Nat) := index77.lookupStars (RankThreeLowData.stars 77) s

theorem tags77 : row77.agrees = true := by kernel_check_true

private theorem part77_0 : Segment (row77.fastSlot terminal77) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part77_4 : Segment (row77.fastSlot terminal77) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part77_8 : Segment (row77.fastSlot terminal77) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part77_12 : Segment (row77.fastSlot terminal77) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part77_16 : Segment (row77.fastSlot terminal77) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part77_20 : Segment (row77.fastSlot terminal77) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part77_24 : Segment (row77.fastSlot terminal77) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part77_28 : Segment (row77.fastSlot terminal77) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part77_32 : Segment (row77.fastSlot terminal77) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part77_36 : Segment (row77.fastSlot terminal77) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part77_40 : Segment (row77.fastSlot terminal77) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part77_44 : Segment (row77.fastSlot terminal77) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part77_48 : Segment (row77.fastSlot terminal77) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part77_52 : Segment (row77.fastSlot terminal77) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part77_56 : Segment (row77.fastSlot terminal77) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part77_60 : Segment (row77.fastSlot terminal77) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay77 : row77.run terminal77 = true :=
  row77.run_of_fast_segment (by decide) terminal77 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part77_0 part77_4) (combine part77_8 part77_12)) (combine (combine part77_16 part77_20) (combine part77_24 part77_28))) (combine (combine (combine part77_32 part77_36) (combine part77_40 part77_44)) (combine (combine part77_48 part77_52) (combine part77_56 part77_60))))

end Levine.RankThreeLowCharts
