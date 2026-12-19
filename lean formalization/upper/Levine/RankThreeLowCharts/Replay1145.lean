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

def terminal1145 (_ : Nat) (s : List Nat) := index1145.lookupStars (RankThreeLowData.stars 1145) s

theorem tags1145 : row1145.agrees = true := by kernel_check_true

private theorem part1145_0 : Segment (row1145.fastSlot terminal1145) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1145_4 : Segment (row1145.fastSlot terminal1145) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1145_8 : Segment (row1145.fastSlot terminal1145) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1145_12 : Segment (row1145.fastSlot terminal1145) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1145_16 : Segment (row1145.fastSlot terminal1145) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1145_20 : Segment (row1145.fastSlot terminal1145) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1145_24 : Segment (row1145.fastSlot terminal1145) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1145_28 : Segment (row1145.fastSlot terminal1145) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1145_32 : Segment (row1145.fastSlot terminal1145) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1145_36 : Segment (row1145.fastSlot terminal1145) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1145_40 : Segment (row1145.fastSlot terminal1145) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1145_44 : Segment (row1145.fastSlot terminal1145) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1145_48 : Segment (row1145.fastSlot terminal1145) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1145_52 : Segment (row1145.fastSlot terminal1145) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1145_56 : Segment (row1145.fastSlot terminal1145) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1145_60 : Segment (row1145.fastSlot terminal1145) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1145 : row1145.run terminal1145 = true :=
  row1145.run_of_fast_segment (by decide) terminal1145 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1145_0 part1145_4) (combine part1145_8 part1145_12)) (combine (combine part1145_16 part1145_20) (combine part1145_24 part1145_28))) (combine (combine (combine part1145_32 part1145_36) (combine part1145_40 part1145_44)) (combine (combine part1145_48 part1145_52) (combine part1145_56 part1145_60))))

end Levine.RankThreeLowCharts
