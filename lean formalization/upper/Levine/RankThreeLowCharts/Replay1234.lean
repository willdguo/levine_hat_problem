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

def terminal1234 (_ : Nat) (s : List Nat) := index1234.lookupStars (RankThreeLowData.stars 1234) s

theorem tags1234 : row1234.agrees = true := by kernel_check_true

private theorem part1234_0 : Segment (row1234.fastSlot terminal1234) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1234_4 : Segment (row1234.fastSlot terminal1234) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1234_8 : Segment (row1234.fastSlot terminal1234) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1234_12 : Segment (row1234.fastSlot terminal1234) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1234_16 : Segment (row1234.fastSlot terminal1234) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1234_20 : Segment (row1234.fastSlot terminal1234) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1234_24 : Segment (row1234.fastSlot terminal1234) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1234_28 : Segment (row1234.fastSlot terminal1234) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1234_32 : Segment (row1234.fastSlot terminal1234) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1234_36 : Segment (row1234.fastSlot terminal1234) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1234_40 : Segment (row1234.fastSlot terminal1234) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1234_44 : Segment (row1234.fastSlot terminal1234) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1234_48 : Segment (row1234.fastSlot terminal1234) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1234_52 : Segment (row1234.fastSlot terminal1234) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1234_56 : Segment (row1234.fastSlot terminal1234) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1234_60 : Segment (row1234.fastSlot terminal1234) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1234 : row1234.run terminal1234 = true :=
  row1234.run_of_fast_segment (by decide) terminal1234 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1234_0 part1234_4) (combine part1234_8 part1234_12)) (combine (combine part1234_16 part1234_20) (combine part1234_24 part1234_28))) (combine (combine (combine part1234_32 part1234_36) (combine part1234_40 part1234_44)) (combine (combine part1234_48 part1234_52) (combine part1234_56 part1234_60))))

end Levine.RankThreeLowCharts
