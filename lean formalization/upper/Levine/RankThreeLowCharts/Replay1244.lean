import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data50
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1244 (_ : Nat) (s : List Nat) := index1244.lookupStars (RankThreeLowData.stars 1244) s

theorem tags1244 : row1244.agrees = true := by kernel_check_true

private theorem part1244_0 : Segment (row1244.fastSlot terminal1244) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1244_4 : Segment (row1244.fastSlot terminal1244) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1244_8 : Segment (row1244.fastSlot terminal1244) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1244_12 : Segment (row1244.fastSlot terminal1244) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1244_16 : Segment (row1244.fastSlot terminal1244) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1244_20 : Segment (row1244.fastSlot terminal1244) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1244_24 : Segment (row1244.fastSlot terminal1244) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1244_28 : Segment (row1244.fastSlot terminal1244) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1244_32 : Segment (row1244.fastSlot terminal1244) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1244_36 : Segment (row1244.fastSlot terminal1244) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1244_40 : Segment (row1244.fastSlot terminal1244) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1244_44 : Segment (row1244.fastSlot terminal1244) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1244_48 : Segment (row1244.fastSlot terminal1244) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1244_52 : Segment (row1244.fastSlot terminal1244) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1244_56 : Segment (row1244.fastSlot terminal1244) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1244_60 : Segment (row1244.fastSlot terminal1244) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1244 : row1244.run terminal1244 = true :=
  row1244.run_of_fast_segment (by decide) terminal1244 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1244_0 part1244_4) (combine part1244_8 part1244_12)) (combine (combine part1244_16 part1244_20) (combine part1244_24 part1244_28))) (combine (combine (combine part1244_32 part1244_36) (combine part1244_40 part1244_44)) (combine (combine part1244_48 part1244_52) (combine part1244_56 part1244_60))))

end Levine.RankThreeLowCharts
