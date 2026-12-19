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

def terminal1166 (_ : Nat) (s : List Nat) := index1166.lookupStars (RankThreeLowData.stars 1166) s

theorem tags1166 : row1166.agrees = true := by kernel_check_true

private theorem part1166_0 : Segment (row1166.fastSlot terminal1166) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1166_4 : Segment (row1166.fastSlot terminal1166) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1166_8 : Segment (row1166.fastSlot terminal1166) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1166_12 : Segment (row1166.fastSlot terminal1166) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1166_16 : Segment (row1166.fastSlot terminal1166) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1166_20 : Segment (row1166.fastSlot terminal1166) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1166_24 : Segment (row1166.fastSlot terminal1166) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1166_28 : Segment (row1166.fastSlot terminal1166) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1166_32 : Segment (row1166.fastSlot terminal1166) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1166_36 : Segment (row1166.fastSlot terminal1166) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1166_40 : Segment (row1166.fastSlot terminal1166) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1166_44 : Segment (row1166.fastSlot terminal1166) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1166_48 : Segment (row1166.fastSlot terminal1166) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1166_52 : Segment (row1166.fastSlot terminal1166) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1166_56 : Segment (row1166.fastSlot terminal1166) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1166_60 : Segment (row1166.fastSlot terminal1166) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1166 : row1166.run terminal1166 = true :=
  row1166.run_of_fast_segment (by decide) terminal1166 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1166_0 part1166_4) (combine part1166_8 part1166_12)) (combine (combine part1166_16 part1166_20) (combine part1166_24 part1166_28))) (combine (combine (combine part1166_32 part1166_36) (combine part1166_40 part1166_44)) (combine (combine part1166_48 part1166_52) (combine part1166_56 part1166_60))))

end Levine.RankThreeLowCharts
