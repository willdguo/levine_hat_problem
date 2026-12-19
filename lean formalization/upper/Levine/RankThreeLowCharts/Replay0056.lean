import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data03
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal56 (_ : Nat) (s : List Nat) := index56.lookupStars (RankThreeLowData.stars 56) s

theorem tags56 : row56.agrees = true := by kernel_check_true

private theorem part56_0 : Segment (row56.fastSlot terminal56) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part56_4 : Segment (row56.fastSlot terminal56) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part56_8 : Segment (row56.fastSlot terminal56) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part56_12 : Segment (row56.fastSlot terminal56) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part56_16 : Segment (row56.fastSlot terminal56) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part56_20 : Segment (row56.fastSlot terminal56) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part56_24 : Segment (row56.fastSlot terminal56) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part56_28 : Segment (row56.fastSlot terminal56) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part56_32 : Segment (row56.fastSlot terminal56) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part56_36 : Segment (row56.fastSlot terminal56) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part56_40 : Segment (row56.fastSlot terminal56) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part56_44 : Segment (row56.fastSlot terminal56) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part56_48 : Segment (row56.fastSlot terminal56) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part56_52 : Segment (row56.fastSlot terminal56) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part56_56 : Segment (row56.fastSlot terminal56) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part56_60 : Segment (row56.fastSlot terminal56) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay56 : row56.run terminal56 = true :=
  row56.run_of_fast_segment (by decide) terminal56 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part56_0 part56_4) (combine part56_8 part56_12)) (combine (combine part56_16 part56_20) (combine part56_24 part56_28))) (combine (combine (combine part56_32 part56_36) (combine part56_40 part56_44)) (combine (combine part56_48 part56_52) (combine part56_56 part56_60))))

end Levine.RankThreeLowCharts
