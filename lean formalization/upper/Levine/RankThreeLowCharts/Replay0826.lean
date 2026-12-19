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

def terminal826 (_ : Nat) (s : List Nat) := index826.lookupStars (RankThreeLowData.stars 826) s

theorem tags826 : row826.agrees = true := by kernel_check_true

private theorem part826_0 : Segment (row826.fastSlot terminal826) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part826_4 : Segment (row826.fastSlot terminal826) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part826_8 : Segment (row826.fastSlot terminal826) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part826_12 : Segment (row826.fastSlot terminal826) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part826_16 : Segment (row826.fastSlot terminal826) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part826_20 : Segment (row826.fastSlot terminal826) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part826_24 : Segment (row826.fastSlot terminal826) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part826_28 : Segment (row826.fastSlot terminal826) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part826_32 : Segment (row826.fastSlot terminal826) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part826_36 : Segment (row826.fastSlot terminal826) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part826_40 : Segment (row826.fastSlot terminal826) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part826_44 : Segment (row826.fastSlot terminal826) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part826_48 : Segment (row826.fastSlot terminal826) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part826_52 : Segment (row826.fastSlot terminal826) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part826_56 : Segment (row826.fastSlot terminal826) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part826_60 : Segment (row826.fastSlot terminal826) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay826 : row826.run terminal826 = true :=
  row826.run_of_fast_segment (by decide) terminal826 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part826_0 part826_4) (combine part826_8 part826_12)) (combine (combine part826_16 part826_20) (combine part826_24 part826_28))) (combine (combine (combine part826_32 part826_36) (combine part826_40 part826_44)) (combine (combine part826_48 part826_52) (combine part826_56 part826_60))))

end Levine.RankThreeLowCharts
