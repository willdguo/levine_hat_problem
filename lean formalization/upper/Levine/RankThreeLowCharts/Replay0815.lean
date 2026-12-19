import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data40
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal815 (_ : Nat) (s : List Nat) := index815.lookupStars (RankThreeLowData.stars 815) s

theorem tags815 : row815.agrees = true := by kernel_check_true

private theorem part815_0 : Segment (row815.fastSlot terminal815) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part815_4 : Segment (row815.fastSlot terminal815) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part815_8 : Segment (row815.fastSlot terminal815) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part815_12 : Segment (row815.fastSlot terminal815) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part815_16 : Segment (row815.fastSlot terminal815) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part815_20 : Segment (row815.fastSlot terminal815) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part815_24 : Segment (row815.fastSlot terminal815) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part815_28 : Segment (row815.fastSlot terminal815) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part815_32 : Segment (row815.fastSlot terminal815) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part815_36 : Segment (row815.fastSlot terminal815) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part815_40 : Segment (row815.fastSlot terminal815) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part815_44 : Segment (row815.fastSlot terminal815) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part815_48 : Segment (row815.fastSlot terminal815) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part815_52 : Segment (row815.fastSlot terminal815) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part815_56 : Segment (row815.fastSlot terminal815) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part815_60 : Segment (row815.fastSlot terminal815) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay815 : row815.run terminal815 = true :=
  row815.run_of_fast_segment (by decide) terminal815 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part815_0 part815_4) (combine part815_8 part815_12)) (combine (combine part815_16 part815_20) (combine part815_24 part815_28))) (combine (combine (combine part815_32 part815_36) (combine part815_40 part815_44)) (combine (combine part815_48 part815_52) (combine part815_56 part815_60))))

end Levine.RankThreeLowCharts
