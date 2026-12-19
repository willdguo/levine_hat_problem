import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data46
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1043 (_ : Nat) (s : List Nat) := index1043.lookupStars (RankThreeLowData.stars 1043) s

theorem tags1043 : row1043.agrees = true := by kernel_check_true

private theorem part1043_0 : Segment (row1043.fastSlot terminal1043) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1043_4 : Segment (row1043.fastSlot terminal1043) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1043_8 : Segment (row1043.fastSlot terminal1043) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1043_12 : Segment (row1043.fastSlot terminal1043) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1043_16 : Segment (row1043.fastSlot terminal1043) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1043_20 : Segment (row1043.fastSlot terminal1043) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1043_24 : Segment (row1043.fastSlot terminal1043) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1043_28 : Segment (row1043.fastSlot terminal1043) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1043_32 : Segment (row1043.fastSlot terminal1043) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1043_36 : Segment (row1043.fastSlot terminal1043) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1043_40 : Segment (row1043.fastSlot terminal1043) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1043_44 : Segment (row1043.fastSlot terminal1043) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1043_48 : Segment (row1043.fastSlot terminal1043) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1043_52 : Segment (row1043.fastSlot terminal1043) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1043_56 : Segment (row1043.fastSlot terminal1043) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1043_60 : Segment (row1043.fastSlot terminal1043) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1043 : row1043.run terminal1043 = true :=
  row1043.run_of_fast_segment (by decide) terminal1043 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1043_0 part1043_4) (combine part1043_8 part1043_12)) (combine (combine part1043_16 part1043_20) (combine part1043_24 part1043_28))) (combine (combine (combine part1043_32 part1043_36) (combine part1043_40 part1043_44)) (combine (combine part1043_48 part1043_52) (combine part1043_56 part1043_60))))

end Levine.RankThreeLowCharts
