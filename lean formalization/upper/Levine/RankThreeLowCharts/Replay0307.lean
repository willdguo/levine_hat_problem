import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data18
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal307 (_ : Nat) (s : List Nat) := index307.lookupStars (RankThreeLowData.stars 307) s

theorem tags307 : row307.agrees = true := by kernel_check_true

private theorem part307_0 : Segment (row307.fastSlot terminal307) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part307_4 : Segment (row307.fastSlot terminal307) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part307_8 : Segment (row307.fastSlot terminal307) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part307_12 : Segment (row307.fastSlot terminal307) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part307_16 : Segment (row307.fastSlot terminal307) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part307_20 : Segment (row307.fastSlot terminal307) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part307_24 : Segment (row307.fastSlot terminal307) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part307_28 : Segment (row307.fastSlot terminal307) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part307_32 : Segment (row307.fastSlot terminal307) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part307_36 : Segment (row307.fastSlot terminal307) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part307_40 : Segment (row307.fastSlot terminal307) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part307_44 : Segment (row307.fastSlot terminal307) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part307_48 : Segment (row307.fastSlot terminal307) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part307_52 : Segment (row307.fastSlot terminal307) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part307_56 : Segment (row307.fastSlot terminal307) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part307_60 : Segment (row307.fastSlot terminal307) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay307 : row307.run terminal307 = true :=
  row307.run_of_fast_segment (by decide) terminal307 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part307_0 part307_4) (combine part307_8 part307_12)) (combine (combine part307_16 part307_20) (combine part307_24 part307_28))) (combine (combine (combine part307_32 part307_36) (combine part307_40 part307_44)) (combine (combine part307_48 part307_52) (combine part307_56 part307_60))))

end Levine.RankThreeLowCharts
