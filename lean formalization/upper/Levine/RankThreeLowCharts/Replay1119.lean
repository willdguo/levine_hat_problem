import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data48
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1119 (_ : Nat) (s : List Nat) := index1119.lookupStars (RankThreeLowData.stars 1119) s

theorem tags1119 : row1119.agrees = true := by kernel_check_true

private theorem part1119_0 : Segment (row1119.fastSlot terminal1119) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1119_4 : Segment (row1119.fastSlot terminal1119) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1119_8 : Segment (row1119.fastSlot terminal1119) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1119_12 : Segment (row1119.fastSlot terminal1119) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1119_16 : Segment (row1119.fastSlot terminal1119) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1119_20 : Segment (row1119.fastSlot terminal1119) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1119_24 : Segment (row1119.fastSlot terminal1119) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1119_28 : Segment (row1119.fastSlot terminal1119) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1119_32 : Segment (row1119.fastSlot terminal1119) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1119_36 : Segment (row1119.fastSlot terminal1119) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1119_40 : Segment (row1119.fastSlot terminal1119) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1119_44 : Segment (row1119.fastSlot terminal1119) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1119_48 : Segment (row1119.fastSlot terminal1119) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1119_52 : Segment (row1119.fastSlot terminal1119) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1119_56 : Segment (row1119.fastSlot terminal1119) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1119_60 : Segment (row1119.fastSlot terminal1119) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1119 : row1119.run terminal1119 = true :=
  row1119.run_of_fast_segment (by decide) terminal1119 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1119_0 part1119_4) (combine part1119_8 part1119_12)) (combine (combine part1119_16 part1119_20) (combine part1119_24 part1119_28))) (combine (combine (combine part1119_32 part1119_36) (combine part1119_40 part1119_44)) (combine (combine part1119_48 part1119_52) (combine part1119_56 part1119_60))))

end Levine.RankThreeLowCharts
