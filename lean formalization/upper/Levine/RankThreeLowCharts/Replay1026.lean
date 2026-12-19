import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data45
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1026 (_ : Nat) (s : List Nat) := index1026.lookupStars (RankThreeLowData.stars 1026) s

theorem tags1026 : row1026.agrees = true := by kernel_check_true

private theorem part1026_0 : Segment (row1026.fastSlot terminal1026) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1026_4 : Segment (row1026.fastSlot terminal1026) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1026_8 : Segment (row1026.fastSlot terminal1026) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1026_12 : Segment (row1026.fastSlot terminal1026) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1026_16 : Segment (row1026.fastSlot terminal1026) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1026_20 : Segment (row1026.fastSlot terminal1026) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1026_24 : Segment (row1026.fastSlot terminal1026) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1026_28 : Segment (row1026.fastSlot terminal1026) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1026_32 : Segment (row1026.fastSlot terminal1026) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1026_36 : Segment (row1026.fastSlot terminal1026) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1026_40 : Segment (row1026.fastSlot terminal1026) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1026_44 : Segment (row1026.fastSlot terminal1026) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1026_48 : Segment (row1026.fastSlot terminal1026) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1026_52 : Segment (row1026.fastSlot terminal1026) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1026_56 : Segment (row1026.fastSlot terminal1026) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1026_60 : Segment (row1026.fastSlot terminal1026) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1026 : row1026.run terminal1026 = true :=
  row1026.run_of_fast_segment (by decide) terminal1026 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1026_0 part1026_4) (combine part1026_8 part1026_12)) (combine (combine part1026_16 part1026_20) (combine part1026_24 part1026_28))) (combine (combine (combine part1026_32 part1026_36) (combine part1026_40 part1026_44)) (combine (combine part1026_48 part1026_52) (combine part1026_56 part1026_60))))

end Levine.RankThreeLowCharts
