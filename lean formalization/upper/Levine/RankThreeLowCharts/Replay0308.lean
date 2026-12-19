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

def terminal308 (_ : Nat) (s : List Nat) := index308.lookupStars (RankThreeLowData.stars 308) s

theorem tags308 : row308.agrees = true := by kernel_check_true

private theorem part308_0 : Segment (row308.fastSlot terminal308) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part308_4 : Segment (row308.fastSlot terminal308) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part308_8 : Segment (row308.fastSlot terminal308) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part308_12 : Segment (row308.fastSlot terminal308) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part308_16 : Segment (row308.fastSlot terminal308) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part308_20 : Segment (row308.fastSlot terminal308) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part308_24 : Segment (row308.fastSlot terminal308) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part308_28 : Segment (row308.fastSlot terminal308) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part308_32 : Segment (row308.fastSlot terminal308) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part308_36 : Segment (row308.fastSlot terminal308) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part308_40 : Segment (row308.fastSlot terminal308) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part308_44 : Segment (row308.fastSlot terminal308) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part308_48 : Segment (row308.fastSlot terminal308) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part308_52 : Segment (row308.fastSlot terminal308) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part308_56 : Segment (row308.fastSlot terminal308) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part308_60 : Segment (row308.fastSlot terminal308) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay308 : row308.run terminal308 = true :=
  row308.run_of_fast_segment (by decide) terminal308 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part308_0 part308_4) (combine part308_8 part308_12)) (combine (combine part308_16 part308_20) (combine part308_24 part308_28))) (combine (combine (combine part308_32 part308_36) (combine part308_40 part308_44)) (combine (combine part308_48 part308_52) (combine part308_56 part308_60))))

end Levine.RankThreeLowCharts
