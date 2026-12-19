import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data10
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal155 (_ : Nat) (s : List Nat) := index155.lookupStars (RankThreeLowData.stars 155) s

theorem tags155 : row155.agrees = true := by kernel_check_true

private theorem part155_0 : Segment (row155.fastSlot terminal155) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part155_4 : Segment (row155.fastSlot terminal155) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part155_8 : Segment (row155.fastSlot terminal155) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part155_12 : Segment (row155.fastSlot terminal155) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part155_16 : Segment (row155.fastSlot terminal155) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part155_20 : Segment (row155.fastSlot terminal155) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part155_24 : Segment (row155.fastSlot terminal155) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part155_28 : Segment (row155.fastSlot terminal155) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part155_32 : Segment (row155.fastSlot terminal155) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part155_36 : Segment (row155.fastSlot terminal155) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part155_40 : Segment (row155.fastSlot terminal155) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part155_44 : Segment (row155.fastSlot terminal155) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part155_48 : Segment (row155.fastSlot terminal155) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part155_52 : Segment (row155.fastSlot terminal155) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part155_56 : Segment (row155.fastSlot terminal155) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part155_60 : Segment (row155.fastSlot terminal155) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay155 : row155.run terminal155 = true :=
  row155.run_of_fast_segment (by decide) terminal155 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part155_0 part155_4) (combine part155_8 part155_12)) (combine (combine part155_16 part155_20) (combine part155_24 part155_28))) (combine (combine (combine part155_32 part155_36) (combine part155_40 part155_44)) (combine (combine part155_48 part155_52) (combine part155_56 part155_60))))

end Levine.RankThreeLowCharts
