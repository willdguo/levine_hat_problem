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

def terminal1150 (_ : Nat) (s : List Nat) := index1150.lookupStars (RankThreeLowData.stars 1150) s

theorem tags1150 : row1150.agrees = true := by kernel_check_true

private theorem part1150_0 : Segment (row1150.fastSlot terminal1150) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1150_4 : Segment (row1150.fastSlot terminal1150) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1150_8 : Segment (row1150.fastSlot terminal1150) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1150_12 : Segment (row1150.fastSlot terminal1150) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1150_16 : Segment (row1150.fastSlot terminal1150) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1150_20 : Segment (row1150.fastSlot terminal1150) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1150_24 : Segment (row1150.fastSlot terminal1150) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1150_28 : Segment (row1150.fastSlot terminal1150) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1150_32 : Segment (row1150.fastSlot terminal1150) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1150_36 : Segment (row1150.fastSlot terminal1150) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1150_40 : Segment (row1150.fastSlot terminal1150) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1150_44 : Segment (row1150.fastSlot terminal1150) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1150_48 : Segment (row1150.fastSlot terminal1150) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1150_52 : Segment (row1150.fastSlot terminal1150) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1150_56 : Segment (row1150.fastSlot terminal1150) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1150_60 : Segment (row1150.fastSlot terminal1150) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1150 : row1150.run terminal1150 = true :=
  row1150.run_of_fast_segment (by decide) terminal1150 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1150_0 part1150_4) (combine part1150_8 part1150_12)) (combine (combine part1150_16 part1150_20) (combine part1150_24 part1150_28))) (combine (combine (combine part1150_32 part1150_36) (combine part1150_40 part1150_44)) (combine (combine part1150_48 part1150_52) (combine part1150_56 part1150_60))))

end Levine.RankThreeLowCharts
