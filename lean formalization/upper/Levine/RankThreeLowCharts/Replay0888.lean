import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data42
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal888 (_ : Nat) (s : List Nat) := index888.lookupStars (RankThreeLowData.stars 888) s

theorem tags888 : row888.agrees = true := by kernel_check_true

private theorem part888_0 : Segment (row888.fastSlot terminal888) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part888_4 : Segment (row888.fastSlot terminal888) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part888_8 : Segment (row888.fastSlot terminal888) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part888_12 : Segment (row888.fastSlot terminal888) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part888_16 : Segment (row888.fastSlot terminal888) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part888_20 : Segment (row888.fastSlot terminal888) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part888_24 : Segment (row888.fastSlot terminal888) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part888_28 : Segment (row888.fastSlot terminal888) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part888_32 : Segment (row888.fastSlot terminal888) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part888_36 : Segment (row888.fastSlot terminal888) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part888_40 : Segment (row888.fastSlot terminal888) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part888_44 : Segment (row888.fastSlot terminal888) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part888_48 : Segment (row888.fastSlot terminal888) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part888_52 : Segment (row888.fastSlot terminal888) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part888_56 : Segment (row888.fastSlot terminal888) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part888_60 : Segment (row888.fastSlot terminal888) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay888 : row888.run terminal888 = true :=
  row888.run_of_fast_segment (by decide) terminal888 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part888_0 part888_4) (combine part888_8 part888_12)) (combine (combine part888_16 part888_20) (combine part888_24 part888_28))) (combine (combine (combine part888_32 part888_36) (combine part888_40 part888_44)) (combine (combine part888_48 part888_52) (combine part888_56 part888_60))))

end Levine.RankThreeLowCharts
