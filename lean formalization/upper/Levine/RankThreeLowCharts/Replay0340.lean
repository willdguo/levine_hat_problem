import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data20
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal340 (_ : Nat) (s : List Nat) := index340.lookupStars (RankThreeLowData.stars 340) s

theorem tags340 : row340.agrees = true := by kernel_check_true

private theorem part340_0 : Segment (row340.fastSlot terminal340) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part340_4 : Segment (row340.fastSlot terminal340) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part340_8 : Segment (row340.fastSlot terminal340) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part340_12 : Segment (row340.fastSlot terminal340) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part340_16 : Segment (row340.fastSlot terminal340) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part340_20 : Segment (row340.fastSlot terminal340) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part340_24 : Segment (row340.fastSlot terminal340) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part340_28 : Segment (row340.fastSlot terminal340) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part340_32 : Segment (row340.fastSlot terminal340) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part340_36 : Segment (row340.fastSlot terminal340) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part340_40 : Segment (row340.fastSlot terminal340) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part340_44 : Segment (row340.fastSlot terminal340) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part340_48 : Segment (row340.fastSlot terminal340) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part340_52 : Segment (row340.fastSlot terminal340) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part340_56 : Segment (row340.fastSlot terminal340) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part340_60 : Segment (row340.fastSlot terminal340) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay340 : row340.run terminal340 = true :=
  row340.run_of_fast_segment (by decide) terminal340 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part340_0 part340_4) (combine part340_8 part340_12)) (combine (combine part340_16 part340_20) (combine part340_24 part340_28))) (combine (combine (combine part340_32 part340_36) (combine part340_40 part340_44)) (combine (combine part340_48 part340_52) (combine part340_56 part340_60))))

end Levine.RankThreeLowCharts
