import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data52
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1349 (_ : Nat) (s : List Nat) := index1349.lookupStars (RankThreeLowData.stars 1349) s

theorem tags1349 : row1349.agrees = true := by kernel_check_true

private theorem part1349_0 : Segment (row1349.fastSlot terminal1349) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1349_4 : Segment (row1349.fastSlot terminal1349) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1349_8 : Segment (row1349.fastSlot terminal1349) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1349_12 : Segment (row1349.fastSlot terminal1349) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1349_16 : Segment (row1349.fastSlot terminal1349) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1349_20 : Segment (row1349.fastSlot terminal1349) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1349_24 : Segment (row1349.fastSlot terminal1349) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1349_28 : Segment (row1349.fastSlot terminal1349) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1349_32 : Segment (row1349.fastSlot terminal1349) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1349_36 : Segment (row1349.fastSlot terminal1349) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1349_40 : Segment (row1349.fastSlot terminal1349) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1349_44 : Segment (row1349.fastSlot terminal1349) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1349_48 : Segment (row1349.fastSlot terminal1349) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1349_52 : Segment (row1349.fastSlot terminal1349) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1349_56 : Segment (row1349.fastSlot terminal1349) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1349_60 : Segment (row1349.fastSlot terminal1349) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1349 : row1349.run terminal1349 = true :=
  row1349.run_of_fast_segment (by decide) terminal1349 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1349_0 part1349_4) (combine part1349_8 part1349_12)) (combine (combine part1349_16 part1349_20) (combine part1349_24 part1349_28))) (combine (combine (combine part1349_32 part1349_36) (combine part1349_40 part1349_44)) (combine (combine part1349_48 part1349_52) (combine part1349_56 part1349_60))))

end Levine.RankThreeLowCharts
