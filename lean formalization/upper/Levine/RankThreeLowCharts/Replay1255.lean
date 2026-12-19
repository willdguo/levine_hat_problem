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

def terminal1255 (_ : Nat) (s : List Nat) := index1255.lookupStars (RankThreeLowData.stars 1255) s

theorem tags1255 : row1255.agrees = true := by kernel_check_true

private theorem part1255_0 : Segment (row1255.fastSlot terminal1255) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1255_4 : Segment (row1255.fastSlot terminal1255) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1255_8 : Segment (row1255.fastSlot terminal1255) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1255_12 : Segment (row1255.fastSlot terminal1255) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1255_16 : Segment (row1255.fastSlot terminal1255) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1255_20 : Segment (row1255.fastSlot terminal1255) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1255_24 : Segment (row1255.fastSlot terminal1255) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1255_28 : Segment (row1255.fastSlot terminal1255) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1255_32 : Segment (row1255.fastSlot terminal1255) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1255_36 : Segment (row1255.fastSlot terminal1255) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1255_40 : Segment (row1255.fastSlot terminal1255) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1255_44 : Segment (row1255.fastSlot terminal1255) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1255_48 : Segment (row1255.fastSlot terminal1255) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1255_52 : Segment (row1255.fastSlot terminal1255) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1255_56 : Segment (row1255.fastSlot terminal1255) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1255_60 : Segment (row1255.fastSlot terminal1255) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1255 : row1255.run terminal1255 = true :=
  row1255.run_of_fast_segment (by decide) terminal1255 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1255_0 part1255_4) (combine part1255_8 part1255_12)) (combine (combine part1255_16 part1255_20) (combine part1255_24 part1255_28))) (combine (combine (combine part1255_32 part1255_36) (combine part1255_40 part1255_44)) (combine (combine part1255_48 part1255_52) (combine part1255_56 part1255_60))))

end Levine.RankThreeLowCharts
