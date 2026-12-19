import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data13
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal245 (_ : Nat) (s : List Nat) := index245.lookupStars (RankThreeLowData.stars 245) s

theorem tags245 : row245.agrees = true := by kernel_check_true

private theorem part245_0 : Segment (row245.fastSlot terminal245) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part245_4 : Segment (row245.fastSlot terminal245) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part245_8 : Segment (row245.fastSlot terminal245) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part245_12 : Segment (row245.fastSlot terminal245) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part245_16 : Segment (row245.fastSlot terminal245) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part245_20 : Segment (row245.fastSlot terminal245) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part245_24 : Segment (row245.fastSlot terminal245) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part245_28 : Segment (row245.fastSlot terminal245) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part245_32 : Segment (row245.fastSlot terminal245) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part245_36 : Segment (row245.fastSlot terminal245) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part245_40 : Segment (row245.fastSlot terminal245) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part245_44 : Segment (row245.fastSlot terminal245) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part245_48 : Segment (row245.fastSlot terminal245) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part245_52 : Segment (row245.fastSlot terminal245) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part245_56 : Segment (row245.fastSlot terminal245) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part245_60 : Segment (row245.fastSlot terminal245) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay245 : row245.run terminal245 = true :=
  row245.run_of_fast_segment (by decide) terminal245 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part245_0 part245_4) (combine part245_8 part245_12)) (combine (combine part245_16 part245_20) (combine part245_24 part245_28))) (combine (combine (combine part245_32 part245_36) (combine part245_40 part245_44)) (combine (combine part245_48 part245_52) (combine part245_56 part245_60))))

end Levine.RankThreeLowCharts
