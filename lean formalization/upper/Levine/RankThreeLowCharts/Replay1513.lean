import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data54
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1513 (_ : Nat) (s : List Nat) := index1513.lookupStars (RankThreeLowData.stars 1513) s

theorem tags1513 : row1513.agrees = true := by kernel_check_true

private theorem part1513_0 : Segment (row1513.fastSlot terminal1513) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1513_4 : Segment (row1513.fastSlot terminal1513) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1513_8 : Segment (row1513.fastSlot terminal1513) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1513_12 : Segment (row1513.fastSlot terminal1513) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1513_16 : Segment (row1513.fastSlot terminal1513) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1513_20 : Segment (row1513.fastSlot terminal1513) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1513_24 : Segment (row1513.fastSlot terminal1513) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1513_28 : Segment (row1513.fastSlot terminal1513) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1513_32 : Segment (row1513.fastSlot terminal1513) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1513_36 : Segment (row1513.fastSlot terminal1513) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1513_40 : Segment (row1513.fastSlot terminal1513) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1513_44 : Segment (row1513.fastSlot terminal1513) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1513_48 : Segment (row1513.fastSlot terminal1513) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1513_52 : Segment (row1513.fastSlot terminal1513) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1513_56 : Segment (row1513.fastSlot terminal1513) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1513_60 : Segment (row1513.fastSlot terminal1513) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1513 : row1513.run terminal1513 = true :=
  row1513.run_of_fast_segment (by decide) terminal1513 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1513_0 part1513_4) (combine part1513_8 part1513_12)) (combine (combine part1513_16 part1513_20) (combine part1513_24 part1513_28))) (combine (combine (combine part1513_32 part1513_36) (combine part1513_40 part1513_44)) (combine (combine part1513_48 part1513_52) (combine part1513_56 part1513_60))))

end Levine.RankThreeLowCharts
