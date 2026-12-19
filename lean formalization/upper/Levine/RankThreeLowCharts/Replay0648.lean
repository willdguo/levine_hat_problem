import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data36
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal648 (_ : Nat) (s : List Nat) := index648.lookupStars (RankThreeLowData.stars 648) s

theorem tags648 : row648.agrees = true := by kernel_check_true

private theorem part648_0 : Segment (row648.fastSlot terminal648) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part648_4 : Segment (row648.fastSlot terminal648) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part648_8 : Segment (row648.fastSlot terminal648) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part648_12 : Segment (row648.fastSlot terminal648) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part648_16 : Segment (row648.fastSlot terminal648) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part648_20 : Segment (row648.fastSlot terminal648) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part648_24 : Segment (row648.fastSlot terminal648) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part648_28 : Segment (row648.fastSlot terminal648) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part648_32 : Segment (row648.fastSlot terminal648) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part648_36 : Segment (row648.fastSlot terminal648) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part648_40 : Segment (row648.fastSlot terminal648) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part648_44 : Segment (row648.fastSlot terminal648) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part648_48 : Segment (row648.fastSlot terminal648) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part648_52 : Segment (row648.fastSlot terminal648) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part648_56 : Segment (row648.fastSlot terminal648) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part648_60 : Segment (row648.fastSlot terminal648) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay648 : row648.run terminal648 = true :=
  row648.run_of_fast_segment (by decide) terminal648 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part648_0 part648_4) (combine part648_8 part648_12)) (combine (combine part648_16 part648_20) (combine part648_24 part648_28))) (combine (combine (combine part648_32 part648_36) (combine part648_40 part648_44)) (combine (combine part648_48 part648_52) (combine part648_56 part648_60))))

end Levine.RankThreeLowCharts
