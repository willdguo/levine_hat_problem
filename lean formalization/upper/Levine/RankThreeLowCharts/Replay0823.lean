import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data41
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal823 (_ : Nat) (s : List Nat) := index823.lookupStars (RankThreeLowData.stars 823) s

theorem tags823 : row823.agrees = true := by kernel_check_true

private theorem part823_0 : Segment (row823.fastSlot terminal823) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part823_4 : Segment (row823.fastSlot terminal823) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part823_8 : Segment (row823.fastSlot terminal823) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part823_12 : Segment (row823.fastSlot terminal823) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part823_16 : Segment (row823.fastSlot terminal823) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part823_20 : Segment (row823.fastSlot terminal823) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part823_24 : Segment (row823.fastSlot terminal823) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part823_28 : Segment (row823.fastSlot terminal823) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part823_32 : Segment (row823.fastSlot terminal823) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part823_36 : Segment (row823.fastSlot terminal823) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part823_40 : Segment (row823.fastSlot terminal823) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part823_44 : Segment (row823.fastSlot terminal823) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part823_48 : Segment (row823.fastSlot terminal823) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part823_52 : Segment (row823.fastSlot terminal823) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part823_56 : Segment (row823.fastSlot terminal823) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part823_60 : Segment (row823.fastSlot terminal823) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay823 : row823.run terminal823 = true :=
  row823.run_of_fast_segment (by decide) terminal823 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part823_0 part823_4) (combine part823_8 part823_12)) (combine (combine part823_16 part823_20) (combine part823_24 part823_28))) (combine (combine (combine part823_32 part823_36) (combine part823_40 part823_44)) (combine (combine part823_48 part823_52) (combine part823_56 part823_60))))

end Levine.RankThreeLowCharts
