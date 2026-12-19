import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data26
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal440 (_ : Nat) (s : List Nat) := index440.lookupStars (RankThreeLowData.stars 440) s

theorem tags440 : row440.agrees = true := by kernel_check_true

private theorem part440_0 : Segment (row440.fastSlot terminal440) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part440_4 : Segment (row440.fastSlot terminal440) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part440_8 : Segment (row440.fastSlot terminal440) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part440_12 : Segment (row440.fastSlot terminal440) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part440_16 : Segment (row440.fastSlot terminal440) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part440_20 : Segment (row440.fastSlot terminal440) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part440_24 : Segment (row440.fastSlot terminal440) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part440_28 : Segment (row440.fastSlot terminal440) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part440_32 : Segment (row440.fastSlot terminal440) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part440_36 : Segment (row440.fastSlot terminal440) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part440_40 : Segment (row440.fastSlot terminal440) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part440_44 : Segment (row440.fastSlot terminal440) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part440_48 : Segment (row440.fastSlot terminal440) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part440_52 : Segment (row440.fastSlot terminal440) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part440_56 : Segment (row440.fastSlot terminal440) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part440_60 : Segment (row440.fastSlot terminal440) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay440 : row440.run terminal440 = true :=
  row440.run_of_fast_segment (by decide) terminal440 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part440_0 part440_4) (combine part440_8 part440_12)) (combine (combine part440_16 part440_20) (combine part440_24 part440_28))) (combine (combine (combine part440_32 part440_36) (combine part440_40 part440_44)) (combine (combine part440_48 part440_52) (combine part440_56 part440_60))))

end Levine.RankThreeLowCharts
