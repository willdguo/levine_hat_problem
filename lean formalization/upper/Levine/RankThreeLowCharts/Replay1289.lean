import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data51
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1289 (_ : Nat) (s : List Nat) := index1289.lookupStars (RankThreeLowData.stars 1289) s

theorem tags1289 : row1289.agrees = true := by kernel_check_true

private theorem part1289_0 : Segment (row1289.fastSlot terminal1289) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1289_4 : Segment (row1289.fastSlot terminal1289) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1289_8 : Segment (row1289.fastSlot terminal1289) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1289_12 : Segment (row1289.fastSlot terminal1289) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1289_16 : Segment (row1289.fastSlot terminal1289) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1289_20 : Segment (row1289.fastSlot terminal1289) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1289_24 : Segment (row1289.fastSlot terminal1289) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1289_28 : Segment (row1289.fastSlot terminal1289) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1289_32 : Segment (row1289.fastSlot terminal1289) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1289_36 : Segment (row1289.fastSlot terminal1289) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1289_40 : Segment (row1289.fastSlot terminal1289) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1289_44 : Segment (row1289.fastSlot terminal1289) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1289_48 : Segment (row1289.fastSlot terminal1289) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1289_52 : Segment (row1289.fastSlot terminal1289) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1289_56 : Segment (row1289.fastSlot terminal1289) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1289_60 : Segment (row1289.fastSlot terminal1289) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1289 : row1289.run terminal1289 = true :=
  row1289.run_of_fast_segment (by decide) terminal1289 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1289_0 part1289_4) (combine part1289_8 part1289_12)) (combine (combine part1289_16 part1289_20) (combine part1289_24 part1289_28))) (combine (combine (combine part1289_32 part1289_36) (combine part1289_40 part1289_44)) (combine (combine part1289_48 part1289_52) (combine part1289_56 part1289_60))))

end Levine.RankThreeLowCharts
