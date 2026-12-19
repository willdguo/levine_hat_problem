import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data04
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal61 (_ : Nat) (s : List Nat) := index61.lookupStars (RankThreeLowData.stars 61) s

theorem tags61 : row61.agrees = true := by kernel_check_true

private theorem part61_0 : Segment (row61.fastSlot terminal61) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part61_4 : Segment (row61.fastSlot terminal61) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part61_8 : Segment (row61.fastSlot terminal61) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part61_12 : Segment (row61.fastSlot terminal61) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part61_16 : Segment (row61.fastSlot terminal61) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part61_20 : Segment (row61.fastSlot terminal61) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part61_24 : Segment (row61.fastSlot terminal61) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part61_28 : Segment (row61.fastSlot terminal61) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part61_32 : Segment (row61.fastSlot terminal61) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part61_36 : Segment (row61.fastSlot terminal61) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part61_40 : Segment (row61.fastSlot terminal61) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part61_44 : Segment (row61.fastSlot terminal61) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part61_48 : Segment (row61.fastSlot terminal61) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part61_52 : Segment (row61.fastSlot terminal61) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part61_56 : Segment (row61.fastSlot terminal61) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part61_60 : Segment (row61.fastSlot terminal61) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay61 : row61.run terminal61 = true :=
  row61.run_of_fast_segment (by decide) terminal61 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part61_0 part61_4) (combine part61_8 part61_12)) (combine (combine part61_16 part61_20) (combine part61_24 part61_28))) (combine (combine (combine part61_32 part61_36) (combine part61_40 part61_44)) (combine (combine part61_48 part61_52) (combine part61_56 part61_60))))

end Levine.RankThreeLowCharts
