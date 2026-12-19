import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data31
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal533 (_ : Nat) (s : List Nat) := index533.lookupStars (RankThreeLowData.stars 533) s

theorem tags533 : row533.agrees = true := by kernel_check_true

private theorem part533_0 : Segment (row533.fastSlot terminal533) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part533_4 : Segment (row533.fastSlot terminal533) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part533_8 : Segment (row533.fastSlot terminal533) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part533_12 : Segment (row533.fastSlot terminal533) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part533_16 : Segment (row533.fastSlot terminal533) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part533_20 : Segment (row533.fastSlot terminal533) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part533_24 : Segment (row533.fastSlot terminal533) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part533_28 : Segment (row533.fastSlot terminal533) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part533_32 : Segment (row533.fastSlot terminal533) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part533_36 : Segment (row533.fastSlot terminal533) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part533_40 : Segment (row533.fastSlot terminal533) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part533_44 : Segment (row533.fastSlot terminal533) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part533_48 : Segment (row533.fastSlot terminal533) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part533_52 : Segment (row533.fastSlot terminal533) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part533_56 : Segment (row533.fastSlot terminal533) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part533_60 : Segment (row533.fastSlot terminal533) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay533 : row533.run terminal533 = true :=
  row533.run_of_fast_segment (by decide) terminal533 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part533_0 part533_4) (combine part533_8 part533_12)) (combine (combine part533_16 part533_20) (combine part533_24 part533_28))) (combine (combine (combine part533_32 part533_36) (combine part533_40 part533_44)) (combine (combine part533_48 part533_52) (combine part533_56 part533_60))))

end Levine.RankThreeLowCharts
