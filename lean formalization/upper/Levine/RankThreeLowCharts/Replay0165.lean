import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data11
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal165 (_ : Nat) (s : List Nat) := index165.lookupStars (RankThreeLowData.stars 165) s

theorem tags165 : row165.agrees = true := by kernel_check_true

private theorem part165_0 : Segment (row165.fastSlot terminal165) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part165_4 : Segment (row165.fastSlot terminal165) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part165_8 : Segment (row165.fastSlot terminal165) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part165_12 : Segment (row165.fastSlot terminal165) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part165_16 : Segment (row165.fastSlot terminal165) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part165_20 : Segment (row165.fastSlot terminal165) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part165_24 : Segment (row165.fastSlot terminal165) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part165_28 : Segment (row165.fastSlot terminal165) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part165_32 : Segment (row165.fastSlot terminal165) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part165_36 : Segment (row165.fastSlot terminal165) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part165_40 : Segment (row165.fastSlot terminal165) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part165_44 : Segment (row165.fastSlot terminal165) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part165_48 : Segment (row165.fastSlot terminal165) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part165_52 : Segment (row165.fastSlot terminal165) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part165_56 : Segment (row165.fastSlot terminal165) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part165_60 : Segment (row165.fastSlot terminal165) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay165 : row165.run terminal165 = true :=
  row165.run_of_fast_segment (by decide) terminal165 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part165_0 part165_4) (combine part165_8 part165_12)) (combine (combine part165_16 part165_20) (combine part165_24 part165_28))) (combine (combine (combine part165_32 part165_36) (combine part165_40 part165_44)) (combine (combine part165_48 part165_52) (combine part165_56 part165_60))))

end Levine.RankThreeLowCharts
