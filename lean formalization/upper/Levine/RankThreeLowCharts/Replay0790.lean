import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data39
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal790 (_ : Nat) (s : List Nat) := index790.lookupStars (RankThreeLowData.stars 790) s

theorem tags790 : row790.agrees = true := by kernel_check_true

private theorem part790_0 : Segment (row790.fastSlot terminal790) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part790_4 : Segment (row790.fastSlot terminal790) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part790_8 : Segment (row790.fastSlot terminal790) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part790_12 : Segment (row790.fastSlot terminal790) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part790_16 : Segment (row790.fastSlot terminal790) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part790_20 : Segment (row790.fastSlot terminal790) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part790_24 : Segment (row790.fastSlot terminal790) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part790_28 : Segment (row790.fastSlot terminal790) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part790_32 : Segment (row790.fastSlot terminal790) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part790_36 : Segment (row790.fastSlot terminal790) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part790_40 : Segment (row790.fastSlot terminal790) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part790_44 : Segment (row790.fastSlot terminal790) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part790_48 : Segment (row790.fastSlot terminal790) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part790_52 : Segment (row790.fastSlot terminal790) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part790_56 : Segment (row790.fastSlot terminal790) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part790_60 : Segment (row790.fastSlot terminal790) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay790 : row790.run terminal790 = true :=
  row790.run_of_fast_segment (by decide) terminal790 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part790_0 part790_4) (combine part790_8 part790_12)) (combine (combine part790_16 part790_20) (combine part790_24 part790_28))) (combine (combine (combine part790_32 part790_36) (combine part790_40 part790_44)) (combine (combine part790_48 part790_52) (combine part790_56 part790_60))))

end Levine.RankThreeLowCharts
