import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data20
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal337 (_ : Nat) (s : List Nat) := index337.lookupStars (RankThreeLowData.stars 337) s

theorem tags337 : row337.agrees = true := by kernel_check_true

private theorem part337_0 : Segment (row337.fastSlot terminal337) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part337_4 : Segment (row337.fastSlot terminal337) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part337_8 : Segment (row337.fastSlot terminal337) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part337_12 : Segment (row337.fastSlot terminal337) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part337_16 : Segment (row337.fastSlot terminal337) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part337_20 : Segment (row337.fastSlot terminal337) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part337_24 : Segment (row337.fastSlot terminal337) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part337_28 : Segment (row337.fastSlot terminal337) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part337_32 : Segment (row337.fastSlot terminal337) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part337_36 : Segment (row337.fastSlot terminal337) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part337_40 : Segment (row337.fastSlot terminal337) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part337_44 : Segment (row337.fastSlot terminal337) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part337_48 : Segment (row337.fastSlot terminal337) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part337_52 : Segment (row337.fastSlot terminal337) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part337_56 : Segment (row337.fastSlot terminal337) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part337_60 : Segment (row337.fastSlot terminal337) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay337 : row337.run terminal337 = true :=
  row337.run_of_fast_segment (by decide) terminal337 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part337_0 part337_4) (combine part337_8 part337_12)) (combine (combine part337_16 part337_20) (combine part337_24 part337_28))) (combine (combine (combine part337_32 part337_36) (combine part337_40 part337_44)) (combine (combine part337_48 part337_52) (combine part337_56 part337_60))))

end Levine.RankThreeLowCharts
