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

def terminal1520 (_ : Nat) (s : List Nat) := index1520.lookupStars (RankThreeLowData.stars 1520) s

theorem tags1520 : row1520.agrees = true := by kernel_check_true

private theorem part1520_0 : Segment (row1520.fastSlot terminal1520) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1520_4 : Segment (row1520.fastSlot terminal1520) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1520_8 : Segment (row1520.fastSlot terminal1520) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1520_12 : Segment (row1520.fastSlot terminal1520) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1520_16 : Segment (row1520.fastSlot terminal1520) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1520_20 : Segment (row1520.fastSlot terminal1520) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1520_24 : Segment (row1520.fastSlot terminal1520) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1520_28 : Segment (row1520.fastSlot terminal1520) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1520_32 : Segment (row1520.fastSlot terminal1520) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1520_36 : Segment (row1520.fastSlot terminal1520) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1520_40 : Segment (row1520.fastSlot terminal1520) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1520_44 : Segment (row1520.fastSlot terminal1520) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1520_48 : Segment (row1520.fastSlot terminal1520) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1520_52 : Segment (row1520.fastSlot terminal1520) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1520_56 : Segment (row1520.fastSlot terminal1520) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1520_60 : Segment (row1520.fastSlot terminal1520) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1520 : row1520.run terminal1520 = true :=
  row1520.run_of_fast_segment (by decide) terminal1520 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1520_0 part1520_4) (combine part1520_8 part1520_12)) (combine (combine part1520_16 part1520_20) (combine part1520_24 part1520_28))) (combine (combine (combine part1520_32 part1520_36) (combine part1520_40 part1520_44)) (combine (combine part1520_48 part1520_52) (combine part1520_56 part1520_60))))

end Levine.RankThreeLowCharts
