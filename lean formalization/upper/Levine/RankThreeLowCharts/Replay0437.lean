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

def terminal437 (_ : Nat) (s : List Nat) := index437.lookupStars (RankThreeLowData.stars 437) s

theorem tags437 : row437.agrees = true := by kernel_check_true

private theorem part437_0 : Segment (row437.fastSlot terminal437) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part437_4 : Segment (row437.fastSlot terminal437) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part437_8 : Segment (row437.fastSlot terminal437) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part437_12 : Segment (row437.fastSlot terminal437) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part437_16 : Segment (row437.fastSlot terminal437) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part437_20 : Segment (row437.fastSlot terminal437) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part437_24 : Segment (row437.fastSlot terminal437) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part437_28 : Segment (row437.fastSlot terminal437) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part437_32 : Segment (row437.fastSlot terminal437) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part437_36 : Segment (row437.fastSlot terminal437) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part437_40 : Segment (row437.fastSlot terminal437) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part437_44 : Segment (row437.fastSlot terminal437) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part437_48 : Segment (row437.fastSlot terminal437) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part437_52 : Segment (row437.fastSlot terminal437) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part437_56 : Segment (row437.fastSlot terminal437) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part437_60 : Segment (row437.fastSlot terminal437) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay437 : row437.run terminal437 = true :=
  row437.run_of_fast_segment (by decide) terminal437 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part437_0 part437_4) (combine part437_8 part437_12)) (combine (combine part437_16 part437_20) (combine part437_24 part437_28))) (combine (combine (combine part437_32 part437_36) (combine part437_40 part437_44)) (combine (combine part437_48 part437_52) (combine part437_56 part437_60))))

end Levine.RankThreeLowCharts
