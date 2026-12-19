import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data47
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1093 (_ : Nat) (s : List Nat) := index1093.lookupStars (RankThreeLowData.stars 1093) s

theorem tags1093 : row1093.agrees = true := by kernel_check_true

private theorem part1093_0 : Segment (row1093.fastSlot terminal1093) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1093_4 : Segment (row1093.fastSlot terminal1093) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1093_8 : Segment (row1093.fastSlot terminal1093) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1093_12 : Segment (row1093.fastSlot terminal1093) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1093_16 : Segment (row1093.fastSlot terminal1093) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1093_20 : Segment (row1093.fastSlot terminal1093) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1093_24 : Segment (row1093.fastSlot terminal1093) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1093_28 : Segment (row1093.fastSlot terminal1093) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1093_32 : Segment (row1093.fastSlot terminal1093) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1093_36 : Segment (row1093.fastSlot terminal1093) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1093_40 : Segment (row1093.fastSlot terminal1093) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1093_44 : Segment (row1093.fastSlot terminal1093) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1093_48 : Segment (row1093.fastSlot terminal1093) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1093_52 : Segment (row1093.fastSlot terminal1093) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1093_56 : Segment (row1093.fastSlot terminal1093) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1093_60 : Segment (row1093.fastSlot terminal1093) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1093 : row1093.run terminal1093 = true :=
  row1093.run_of_fast_segment (by decide) terminal1093 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1093_0 part1093_4) (combine part1093_8 part1093_12)) (combine (combine part1093_16 part1093_20) (combine part1093_24 part1093_28))) (combine (combine (combine part1093_32 part1093_36) (combine part1093_40 part1093_44)) (combine (combine part1093_48 part1093_52) (combine part1093_56 part1093_60))))

end Levine.RankThreeLowCharts
