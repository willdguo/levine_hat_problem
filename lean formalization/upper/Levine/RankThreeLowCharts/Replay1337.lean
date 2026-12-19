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

def terminal1337 (_ : Nat) (s : List Nat) := index1337.lookupStars (RankThreeLowData.stars 1337) s

theorem tags1337 : row1337.agrees = true := by kernel_check_true

private theorem part1337_0 : Segment (row1337.fastSlot terminal1337) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1337_4 : Segment (row1337.fastSlot terminal1337) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1337_8 : Segment (row1337.fastSlot terminal1337) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1337_12 : Segment (row1337.fastSlot terminal1337) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1337_16 : Segment (row1337.fastSlot terminal1337) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1337_20 : Segment (row1337.fastSlot terminal1337) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1337_24 : Segment (row1337.fastSlot terminal1337) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1337_28 : Segment (row1337.fastSlot terminal1337) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1337_32 : Segment (row1337.fastSlot terminal1337) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1337_36 : Segment (row1337.fastSlot terminal1337) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1337_40 : Segment (row1337.fastSlot terminal1337) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1337_44 : Segment (row1337.fastSlot terminal1337) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1337_48 : Segment (row1337.fastSlot terminal1337) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1337_52 : Segment (row1337.fastSlot terminal1337) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1337_56 : Segment (row1337.fastSlot terminal1337) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1337_60 : Segment (row1337.fastSlot terminal1337) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1337 : row1337.run terminal1337 = true :=
  row1337.run_of_fast_segment (by decide) terminal1337 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1337_0 part1337_4) (combine part1337_8 part1337_12)) (combine (combine part1337_16 part1337_20) (combine part1337_24 part1337_28))) (combine (combine (combine part1337_32 part1337_36) (combine part1337_40 part1337_44)) (combine (combine part1337_48 part1337_52) (combine part1337_56 part1337_60))))

end Levine.RankThreeLowCharts
