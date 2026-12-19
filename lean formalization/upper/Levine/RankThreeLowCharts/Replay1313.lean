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

def terminal1313 (_ : Nat) (s : List Nat) := index1313.lookupStars (RankThreeLowData.stars 1313) s

theorem tags1313 : row1313.agrees = true := by kernel_check_true

private theorem part1313_0 : Segment (row1313.fastSlot terminal1313) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1313_4 : Segment (row1313.fastSlot terminal1313) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1313_8 : Segment (row1313.fastSlot terminal1313) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1313_12 : Segment (row1313.fastSlot terminal1313) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1313_16 : Segment (row1313.fastSlot terminal1313) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1313_20 : Segment (row1313.fastSlot terminal1313) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1313_24 : Segment (row1313.fastSlot terminal1313) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1313_28 : Segment (row1313.fastSlot terminal1313) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1313_32 : Segment (row1313.fastSlot terminal1313) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1313_36 : Segment (row1313.fastSlot terminal1313) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1313_40 : Segment (row1313.fastSlot terminal1313) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1313_44 : Segment (row1313.fastSlot terminal1313) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1313_48 : Segment (row1313.fastSlot terminal1313) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1313_52 : Segment (row1313.fastSlot terminal1313) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1313_56 : Segment (row1313.fastSlot terminal1313) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1313_60 : Segment (row1313.fastSlot terminal1313) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1313 : row1313.run terminal1313 = true :=
  row1313.run_of_fast_segment (by decide) terminal1313 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1313_0 part1313_4) (combine part1313_8 part1313_12)) (combine (combine part1313_16 part1313_20) (combine part1313_24 part1313_28))) (combine (combine (combine part1313_32 part1313_36) (combine part1313_40 part1313_44)) (combine (combine part1313_48 part1313_52) (combine part1313_56 part1313_60))))

end Levine.RankThreeLowCharts
