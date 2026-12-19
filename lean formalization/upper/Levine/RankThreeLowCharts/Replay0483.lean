import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data28
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal483 (_ : Nat) (s : List Nat) := index483.lookupStars (RankThreeLowData.stars 483) s

theorem tags483 : row483.agrees = true := by kernel_check_true

private theorem part483_0 : Segment (row483.fastSlot terminal483) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part483_4 : Segment (row483.fastSlot terminal483) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part483_8 : Segment (row483.fastSlot terminal483) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part483_12 : Segment (row483.fastSlot terminal483) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part483_16 : Segment (row483.fastSlot terminal483) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part483_20 : Segment (row483.fastSlot terminal483) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part483_24 : Segment (row483.fastSlot terminal483) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part483_28 : Segment (row483.fastSlot terminal483) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part483_32 : Segment (row483.fastSlot terminal483) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part483_36 : Segment (row483.fastSlot terminal483) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part483_40 : Segment (row483.fastSlot terminal483) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part483_44 : Segment (row483.fastSlot terminal483) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part483_48 : Segment (row483.fastSlot terminal483) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part483_52 : Segment (row483.fastSlot terminal483) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part483_56 : Segment (row483.fastSlot terminal483) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part483_60 : Segment (row483.fastSlot terminal483) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay483 : row483.run terminal483 = true :=
  row483.run_of_fast_segment (by decide) terminal483 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part483_0 part483_4) (combine part483_8 part483_12)) (combine (combine part483_16 part483_20) (combine part483_24 part483_28))) (combine (combine (combine part483_32 part483_36) (combine part483_40 part483_44)) (combine (combine part483_48 part483_52) (combine part483_56 part483_60))))

end Levine.RankThreeLowCharts
