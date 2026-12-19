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

def terminal375 (_ : Nat) (s : List Nat) := index375.lookupStars (RankThreeLowData.stars 375) s

theorem tags375 : row375.agrees = true := by kernel_check_true

private theorem part375_0 : Segment (row375.fastSlot terminal375) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part375_4 : Segment (row375.fastSlot terminal375) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part375_8 : Segment (row375.fastSlot terminal375) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part375_12 : Segment (row375.fastSlot terminal375) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part375_16 : Segment (row375.fastSlot terminal375) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part375_20 : Segment (row375.fastSlot terminal375) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part375_24 : Segment (row375.fastSlot terminal375) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part375_28 : Segment (row375.fastSlot terminal375) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part375_32 : Segment (row375.fastSlot terminal375) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part375_36 : Segment (row375.fastSlot terminal375) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part375_40 : Segment (row375.fastSlot terminal375) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part375_44 : Segment (row375.fastSlot terminal375) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part375_48 : Segment (row375.fastSlot terminal375) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part375_52 : Segment (row375.fastSlot terminal375) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part375_56 : Segment (row375.fastSlot terminal375) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part375_60 : Segment (row375.fastSlot terminal375) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay375 : row375.run terminal375 = true :=
  row375.run_of_fast_segment (by decide) terminal375 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part375_0 part375_4) (combine part375_8 part375_12)) (combine (combine part375_16 part375_20) (combine part375_24 part375_28))) (combine (combine (combine part375_32 part375_36) (combine part375_40 part375_44)) (combine (combine part375_48 part375_52) (combine part375_56 part375_60))))

end Levine.RankThreeLowCharts
