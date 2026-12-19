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

def terminal1024 (_ : Nat) (s : List Nat) := index1024.lookupStars (RankThreeLowData.stars 1024) s

theorem tags1024 : row1024.agrees = true := by kernel_check_true

private theorem part1024_0 : Segment (row1024.fastSlot terminal1024) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1024_4 : Segment (row1024.fastSlot terminal1024) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1024_8 : Segment (row1024.fastSlot terminal1024) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1024_12 : Segment (row1024.fastSlot terminal1024) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1024_16 : Segment (row1024.fastSlot terminal1024) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1024_20 : Segment (row1024.fastSlot terminal1024) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1024_24 : Segment (row1024.fastSlot terminal1024) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1024_28 : Segment (row1024.fastSlot terminal1024) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1024_32 : Segment (row1024.fastSlot terminal1024) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1024_36 : Segment (row1024.fastSlot terminal1024) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1024_40 : Segment (row1024.fastSlot terminal1024) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1024_44 : Segment (row1024.fastSlot terminal1024) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1024_48 : Segment (row1024.fastSlot terminal1024) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1024_52 : Segment (row1024.fastSlot terminal1024) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1024_56 : Segment (row1024.fastSlot terminal1024) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1024_60 : Segment (row1024.fastSlot terminal1024) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1024 : row1024.run terminal1024 = true :=
  row1024.run_of_fast_segment (by decide) terminal1024 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1024_0 part1024_4) (combine part1024_8 part1024_12)) (combine (combine part1024_16 part1024_20) (combine part1024_24 part1024_28))) (combine (combine (combine part1024_32 part1024_36) (combine part1024_40 part1024_44)) (combine (combine part1024_48 part1024_52) (combine part1024_56 part1024_60))))

end Levine.RankThreeLowCharts
