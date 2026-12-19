import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data22
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal374 (_ : Nat) (s : List Nat) := index374.lookupStars (RankThreeLowData.stars 374) s

theorem tags374 : row374.agrees = true := by kernel_check_true

private theorem part374_0 : Segment (row374.fastSlot terminal374) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part374_4 : Segment (row374.fastSlot terminal374) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part374_8 : Segment (row374.fastSlot terminal374) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part374_12 : Segment (row374.fastSlot terminal374) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part374_16 : Segment (row374.fastSlot terminal374) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part374_20 : Segment (row374.fastSlot terminal374) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part374_24 : Segment (row374.fastSlot terminal374) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part374_28 : Segment (row374.fastSlot terminal374) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part374_32 : Segment (row374.fastSlot terminal374) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part374_36 : Segment (row374.fastSlot terminal374) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part374_40 : Segment (row374.fastSlot terminal374) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part374_44 : Segment (row374.fastSlot terminal374) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part374_48 : Segment (row374.fastSlot terminal374) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part374_52 : Segment (row374.fastSlot terminal374) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part374_56 : Segment (row374.fastSlot terminal374) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part374_60 : Segment (row374.fastSlot terminal374) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay374 : row374.run terminal374 = true :=
  row374.run_of_fast_segment (by decide) terminal374 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part374_0 part374_4) (combine part374_8 part374_12)) (combine (combine part374_16 part374_20) (combine part374_24 part374_28))) (combine (combine (combine part374_32 part374_36) (combine part374_40 part374_44)) (combine (combine part374_48 part374_52) (combine part374_56 part374_60))))

end Levine.RankThreeLowCharts
