import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data46
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1051 (_ : Nat) (s : List Nat) := index1051.lookupStars (RankThreeLowData.stars 1051) s

theorem tags1051 : row1051.agrees = true := by kernel_check_true

private theorem part1051_0 : Segment (row1051.fastSlot terminal1051) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1051_4 : Segment (row1051.fastSlot terminal1051) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1051_8 : Segment (row1051.fastSlot terminal1051) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1051_12 : Segment (row1051.fastSlot terminal1051) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1051_16 : Segment (row1051.fastSlot terminal1051) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1051_20 : Segment (row1051.fastSlot terminal1051) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1051_24 : Segment (row1051.fastSlot terminal1051) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1051_28 : Segment (row1051.fastSlot terminal1051) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1051_32 : Segment (row1051.fastSlot terminal1051) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1051_36 : Segment (row1051.fastSlot terminal1051) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1051_40 : Segment (row1051.fastSlot terminal1051) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1051_44 : Segment (row1051.fastSlot terminal1051) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1051_48 : Segment (row1051.fastSlot terminal1051) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1051_52 : Segment (row1051.fastSlot terminal1051) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1051_56 : Segment (row1051.fastSlot terminal1051) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1051_60 : Segment (row1051.fastSlot terminal1051) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1051 : row1051.run terminal1051 = true :=
  row1051.run_of_fast_segment (by decide) terminal1051 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1051_0 part1051_4) (combine part1051_8 part1051_12)) (combine (combine part1051_16 part1051_20) (combine part1051_24 part1051_28))) (combine (combine (combine part1051_32 part1051_36) (combine part1051_40 part1051_44)) (combine (combine part1051_48 part1051_52) (combine part1051_56 part1051_60))))

end Levine.RankThreeLowCharts
