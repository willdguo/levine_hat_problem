import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data34
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal579 (_ : Nat) (s : List Nat) := index579.lookupStars (RankThreeLowData.stars 579) s

theorem tags579 : row579.agrees = true := by kernel_check_true

private theorem part579_0 : Segment (row579.fastSlot terminal579) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part579_4 : Segment (row579.fastSlot terminal579) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part579_8 : Segment (row579.fastSlot terminal579) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part579_12 : Segment (row579.fastSlot terminal579) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part579_16 : Segment (row579.fastSlot terminal579) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part579_20 : Segment (row579.fastSlot terminal579) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part579_24 : Segment (row579.fastSlot terminal579) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part579_28 : Segment (row579.fastSlot terminal579) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part579_32 : Segment (row579.fastSlot terminal579) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part579_36 : Segment (row579.fastSlot terminal579) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part579_40 : Segment (row579.fastSlot terminal579) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part579_44 : Segment (row579.fastSlot terminal579) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part579_48 : Segment (row579.fastSlot terminal579) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part579_52 : Segment (row579.fastSlot terminal579) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part579_56 : Segment (row579.fastSlot terminal579) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part579_60 : Segment (row579.fastSlot terminal579) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay579 : row579.run terminal579 = true :=
  row579.run_of_fast_segment (by decide) terminal579 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part579_0 part579_4) (combine part579_8 part579_12)) (combine (combine part579_16 part579_20) (combine part579_24 part579_28))) (combine (combine (combine part579_32 part579_36) (combine part579_40 part579_44)) (combine (combine part579_48 part579_52) (combine part579_56 part579_60))))

end Levine.RankThreeLowCharts
