import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data52
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1373 (_ : Nat) (s : List Nat) := index1373.lookupStars (RankThreeLowData.stars 1373) s

theorem tags1373 : row1373.agrees = true := by kernel_check_true

private theorem part1373_0 : Segment (row1373.fastSlot terminal1373) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1373_4 : Segment (row1373.fastSlot terminal1373) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1373_8 : Segment (row1373.fastSlot terminal1373) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1373_12 : Segment (row1373.fastSlot terminal1373) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1373_16 : Segment (row1373.fastSlot terminal1373) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1373_20 : Segment (row1373.fastSlot terminal1373) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1373_24 : Segment (row1373.fastSlot terminal1373) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1373_28 : Segment (row1373.fastSlot terminal1373) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1373_32 : Segment (row1373.fastSlot terminal1373) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1373_36 : Segment (row1373.fastSlot terminal1373) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1373_40 : Segment (row1373.fastSlot terminal1373) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1373_44 : Segment (row1373.fastSlot terminal1373) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1373_48 : Segment (row1373.fastSlot terminal1373) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1373_52 : Segment (row1373.fastSlot terminal1373) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1373_56 : Segment (row1373.fastSlot terminal1373) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1373_60 : Segment (row1373.fastSlot terminal1373) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1373 : row1373.run terminal1373 = true :=
  row1373.run_of_fast_segment (by decide) terminal1373 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1373_0 part1373_4) (combine part1373_8 part1373_12)) (combine (combine part1373_16 part1373_20) (combine part1373_24 part1373_28))) (combine (combine (combine part1373_32 part1373_36) (combine part1373_40 part1373_44)) (combine (combine part1373_48 part1373_52) (combine part1373_56 part1373_60))))

end Levine.RankThreeLowCharts
