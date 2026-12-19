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

def terminal1500 (_ : Nat) (s : List Nat) := index1500.lookupStars (RankThreeLowData.stars 1500) s

theorem tags1500 : row1500.agrees = true := by kernel_check_true

private theorem part1500_0 : Segment (row1500.fastSlot terminal1500) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1500_4 : Segment (row1500.fastSlot terminal1500) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1500_8 : Segment (row1500.fastSlot terminal1500) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1500_12 : Segment (row1500.fastSlot terminal1500) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1500_16 : Segment (row1500.fastSlot terminal1500) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1500_20 : Segment (row1500.fastSlot terminal1500) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1500_24 : Segment (row1500.fastSlot terminal1500) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1500_28 : Segment (row1500.fastSlot terminal1500) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1500_32 : Segment (row1500.fastSlot terminal1500) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1500_36 : Segment (row1500.fastSlot terminal1500) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1500_40 : Segment (row1500.fastSlot terminal1500) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1500_44 : Segment (row1500.fastSlot terminal1500) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1500_48 : Segment (row1500.fastSlot terminal1500) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1500_52 : Segment (row1500.fastSlot terminal1500) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1500_56 : Segment (row1500.fastSlot terminal1500) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1500_60 : Segment (row1500.fastSlot terminal1500) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1500 : row1500.run terminal1500 = true :=
  row1500.run_of_fast_segment (by decide) terminal1500 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1500_0 part1500_4) (combine part1500_8 part1500_12)) (combine (combine part1500_16 part1500_20) (combine part1500_24 part1500_28))) (combine (combine (combine part1500_32 part1500_36) (combine part1500_40 part1500_44)) (combine (combine part1500_48 part1500_52) (combine part1500_56 part1500_60))))

end Levine.RankThreeLowCharts
