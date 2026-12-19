import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data33

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal567 (_ : Nat) (_ : List Nat) := false

theorem tags567 : row567.agrees = true := by kernel_check_true

private theorem part567_0 : Segment (row567.fastSlot terminal567) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part567_4 : Segment (row567.fastSlot terminal567) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part567_8 : Segment (row567.fastSlot terminal567) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part567_12 : Segment (row567.fastSlot terminal567) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part567_16 : Segment (row567.fastSlot terminal567) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part567_20 : Segment (row567.fastSlot terminal567) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part567_24 : Segment (row567.fastSlot terminal567) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part567_28 : Segment (row567.fastSlot terminal567) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part567_32 : Segment (row567.fastSlot terminal567) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part567_36 : Segment (row567.fastSlot terminal567) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part567_40 : Segment (row567.fastSlot terminal567) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part567_44 : Segment (row567.fastSlot terminal567) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part567_48 : Segment (row567.fastSlot terminal567) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part567_52 : Segment (row567.fastSlot terminal567) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part567_56 : Segment (row567.fastSlot terminal567) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part567_60 : Segment (row567.fastSlot terminal567) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay567 : row567.run terminal567 = true :=
  row567.run_of_fast_segment (by decide) terminal567 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part567_0 part567_4) (combine part567_8 part567_12)) (combine (combine part567_16 part567_20) (combine part567_24 part567_28))) (combine (combine (combine part567_32 part567_36) (combine part567_40 part567_44)) (combine (combine part567_48 part567_52) (combine part567_56 part567_60))))

end Levine.RankThreeLowCharts
