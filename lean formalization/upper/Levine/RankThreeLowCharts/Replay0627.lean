import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data35
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal627 (_ : Nat) (s : List Nat) := index627.lookupStars (RankThreeLowData.stars 627) s

theorem tags627 : row627.agrees = true := by kernel_check_true

private theorem part627_0 : Segment (row627.fastSlot terminal627) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part627_4 : Segment (row627.fastSlot terminal627) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part627_8 : Segment (row627.fastSlot terminal627) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part627_12 : Segment (row627.fastSlot terminal627) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part627_16 : Segment (row627.fastSlot terminal627) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part627_20 : Segment (row627.fastSlot terminal627) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part627_24 : Segment (row627.fastSlot terminal627) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part627_28 : Segment (row627.fastSlot terminal627) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part627_32 : Segment (row627.fastSlot terminal627) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part627_36 : Segment (row627.fastSlot terminal627) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part627_40 : Segment (row627.fastSlot terminal627) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part627_44 : Segment (row627.fastSlot terminal627) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part627_48 : Segment (row627.fastSlot terminal627) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part627_52 : Segment (row627.fastSlot terminal627) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part627_56 : Segment (row627.fastSlot terminal627) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part627_60 : Segment (row627.fastSlot terminal627) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay627 : row627.run terminal627 = true :=
  row627.run_of_fast_segment (by decide) terminal627 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part627_0 part627_4) (combine part627_8 part627_12)) (combine (combine part627_16 part627_20) (combine part627_24 part627_28))) (combine (combine (combine part627_32 part627_36) (combine part627_40 part627_44)) (combine (combine part627_48 part627_52) (combine part627_56 part627_60))))

end Levine.RankThreeLowCharts
