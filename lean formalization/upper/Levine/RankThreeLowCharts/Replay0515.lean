import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data30
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal515 (_ : Nat) (s : List Nat) := index515.lookupStars (RankThreeLowData.stars 515) s

theorem tags515 : row515.agrees = true := by kernel_check_true

private theorem part515_0 : Segment (row515.fastSlot terminal515) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part515_4 : Segment (row515.fastSlot terminal515) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part515_8 : Segment (row515.fastSlot terminal515) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part515_12 : Segment (row515.fastSlot terminal515) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part515_16 : Segment (row515.fastSlot terminal515) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part515_20 : Segment (row515.fastSlot terminal515) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part515_24 : Segment (row515.fastSlot terminal515) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part515_28 : Segment (row515.fastSlot terminal515) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part515_32 : Segment (row515.fastSlot terminal515) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part515_36 : Segment (row515.fastSlot terminal515) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part515_40 : Segment (row515.fastSlot terminal515) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part515_44 : Segment (row515.fastSlot terminal515) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part515_48 : Segment (row515.fastSlot terminal515) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part515_52 : Segment (row515.fastSlot terminal515) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part515_56 : Segment (row515.fastSlot terminal515) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part515_60 : Segment (row515.fastSlot terminal515) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay515 : row515.run terminal515 = true :=
  row515.run_of_fast_segment (by decide) terminal515 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part515_0 part515_4) (combine part515_8 part515_12)) (combine (combine part515_16 part515_20) (combine part515_24 part515_28))) (combine (combine (combine part515_32 part515_36) (combine part515_40 part515_44)) (combine (combine part515_48 part515_52) (combine part515_56 part515_60))))

end Levine.RankThreeLowCharts
