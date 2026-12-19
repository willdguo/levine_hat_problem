import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data16
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal278 (_ : Nat) (s : List Nat) := index278.lookupStars (RankThreeLowData.stars 278) s

theorem tags278 : row278.agrees = true := by kernel_check_true

private theorem part278_0 : Segment (row278.fastSlot terminal278) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part278_4 : Segment (row278.fastSlot terminal278) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part278_8 : Segment (row278.fastSlot terminal278) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part278_12 : Segment (row278.fastSlot terminal278) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part278_16 : Segment (row278.fastSlot terminal278) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part278_20 : Segment (row278.fastSlot terminal278) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part278_24 : Segment (row278.fastSlot terminal278) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part278_28 : Segment (row278.fastSlot terminal278) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part278_32 : Segment (row278.fastSlot terminal278) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part278_36 : Segment (row278.fastSlot terminal278) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part278_40 : Segment (row278.fastSlot terminal278) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part278_44 : Segment (row278.fastSlot terminal278) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part278_48 : Segment (row278.fastSlot terminal278) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part278_52 : Segment (row278.fastSlot terminal278) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part278_56 : Segment (row278.fastSlot terminal278) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part278_60 : Segment (row278.fastSlot terminal278) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay278 : row278.run terminal278 = true :=
  row278.run_of_fast_segment (by decide) terminal278 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part278_0 part278_4) (combine part278_8 part278_12)) (combine (combine part278_16 part278_20) (combine part278_24 part278_28))) (combine (combine (combine part278_32 part278_36) (combine part278_40 part278_44)) (combine (combine part278_48 part278_52) (combine part278_56 part278_60))))

end Levine.RankThreeLowCharts
