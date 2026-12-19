import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data39
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal747 (_ : Nat) (s : List Nat) := index747.lookupStars (RankThreeLowData.stars 747) s

theorem tags747 : row747.agrees = true := by kernel_check_true

private theorem part747_0 : Segment (row747.fastSlot terminal747) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part747_4 : Segment (row747.fastSlot terminal747) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part747_8 : Segment (row747.fastSlot terminal747) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part747_12 : Segment (row747.fastSlot terminal747) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part747_16 : Segment (row747.fastSlot terminal747) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part747_20 : Segment (row747.fastSlot terminal747) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part747_24 : Segment (row747.fastSlot terminal747) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part747_28 : Segment (row747.fastSlot terminal747) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part747_32 : Segment (row747.fastSlot terminal747) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part747_36 : Segment (row747.fastSlot terminal747) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part747_40 : Segment (row747.fastSlot terminal747) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part747_44 : Segment (row747.fastSlot terminal747) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part747_48 : Segment (row747.fastSlot terminal747) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part747_52 : Segment (row747.fastSlot terminal747) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part747_56 : Segment (row747.fastSlot terminal747) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part747_60 : Segment (row747.fastSlot terminal747) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay747 : row747.run terminal747 = true :=
  row747.run_of_fast_segment (by decide) terminal747 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part747_0 part747_4) (combine part747_8 part747_12)) (combine (combine part747_16 part747_20) (combine part747_24 part747_28))) (combine (combine (combine part747_32 part747_36) (combine part747_40 part747_44)) (combine (combine part747_48 part747_52) (combine part747_56 part747_60))))

end Levine.RankThreeLowCharts
