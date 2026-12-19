import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data44
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1018 (_ : Nat) (s : List Nat) := index1018.lookupStars (RankThreeLowData.stars 1018) s

theorem tags1018 : row1018.agrees = true := by kernel_check_true

private theorem part1018_0 : Segment (row1018.fastSlot terminal1018) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1018_4 : Segment (row1018.fastSlot terminal1018) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1018_8 : Segment (row1018.fastSlot terminal1018) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1018_12 : Segment (row1018.fastSlot terminal1018) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1018_16 : Segment (row1018.fastSlot terminal1018) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1018_20 : Segment (row1018.fastSlot terminal1018) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1018_24 : Segment (row1018.fastSlot terminal1018) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1018_28 : Segment (row1018.fastSlot terminal1018) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1018_32 : Segment (row1018.fastSlot terminal1018) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1018_36 : Segment (row1018.fastSlot terminal1018) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1018_40 : Segment (row1018.fastSlot terminal1018) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1018_44 : Segment (row1018.fastSlot terminal1018) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1018_48 : Segment (row1018.fastSlot terminal1018) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1018_52 : Segment (row1018.fastSlot terminal1018) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1018_56 : Segment (row1018.fastSlot terminal1018) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1018_60 : Segment (row1018.fastSlot terminal1018) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1018 : row1018.run terminal1018 = true :=
  row1018.run_of_fast_segment (by decide) terminal1018 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1018_0 part1018_4) (combine part1018_8 part1018_12)) (combine (combine part1018_16 part1018_20) (combine part1018_24 part1018_28))) (combine (combine (combine part1018_32 part1018_36) (combine part1018_40 part1018_44)) (combine (combine part1018_48 part1018_52) (combine part1018_56 part1018_60))))

end Levine.RankThreeLowCharts
