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

def terminal811 (_ : Nat) (s : List Nat) := index811.lookupStars (RankThreeLowData.stars 811) s

theorem tags811 : row811.agrees = true := by kernel_check_true

private theorem part811_0 : Segment (row811.fastSlot terminal811) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part811_4 : Segment (row811.fastSlot terminal811) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part811_8 : Segment (row811.fastSlot terminal811) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part811_12 : Segment (row811.fastSlot terminal811) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part811_16 : Segment (row811.fastSlot terminal811) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part811_20 : Segment (row811.fastSlot terminal811) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part811_24 : Segment (row811.fastSlot terminal811) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part811_28 : Segment (row811.fastSlot terminal811) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part811_32 : Segment (row811.fastSlot terminal811) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part811_36 : Segment (row811.fastSlot terminal811) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part811_40 : Segment (row811.fastSlot terminal811) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part811_44 : Segment (row811.fastSlot terminal811) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part811_48 : Segment (row811.fastSlot terminal811) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part811_52 : Segment (row811.fastSlot terminal811) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part811_56 : Segment (row811.fastSlot terminal811) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part811_60 : Segment (row811.fastSlot terminal811) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay811 : row811.run terminal811 = true :=
  row811.run_of_fast_segment (by decide) terminal811 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part811_0 part811_4) (combine part811_8 part811_12)) (combine (combine part811_16 part811_20) (combine part811_24 part811_28))) (combine (combine (combine part811_32 part811_36) (combine part811_40 part811_44)) (combine (combine part811_48 part811_52) (combine part811_56 part811_60))))

end Levine.RankThreeLowCharts
