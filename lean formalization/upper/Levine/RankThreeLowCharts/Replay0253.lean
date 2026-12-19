import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data14
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal253 (_ : Nat) (s : List Nat) := index253.lookupStars (RankThreeLowData.stars 253) s

theorem tags253 : row253.agrees = true := by kernel_check_true

private theorem part253_0 : Segment (row253.fastSlot terminal253) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part253_4 : Segment (row253.fastSlot terminal253) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part253_8 : Segment (row253.fastSlot terminal253) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part253_12 : Segment (row253.fastSlot terminal253) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part253_16 : Segment (row253.fastSlot terminal253) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part253_20 : Segment (row253.fastSlot terminal253) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part253_24 : Segment (row253.fastSlot terminal253) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part253_28 : Segment (row253.fastSlot terminal253) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part253_32 : Segment (row253.fastSlot terminal253) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part253_36 : Segment (row253.fastSlot terminal253) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part253_40 : Segment (row253.fastSlot terminal253) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part253_44 : Segment (row253.fastSlot terminal253) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part253_48 : Segment (row253.fastSlot terminal253) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part253_52 : Segment (row253.fastSlot terminal253) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part253_56 : Segment (row253.fastSlot terminal253) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part253_60 : Segment (row253.fastSlot terminal253) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay253 : row253.run terminal253 = true :=
  row253.run_of_fast_segment (by decide) terminal253 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part253_0 part253_4) (combine part253_8 part253_12)) (combine (combine part253_16 part253_20) (combine part253_24 part253_28))) (combine (combine (combine part253_32 part253_36) (combine part253_40 part253_44)) (combine (combine part253_48 part253_52) (combine part253_56 part253_60))))

end Levine.RankThreeLowCharts
