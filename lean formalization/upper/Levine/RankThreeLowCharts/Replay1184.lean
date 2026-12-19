import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data49

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1184 (_ : Nat) (_ : List Nat) := false

theorem tags1184 : row1184.agrees = true := by kernel_check_true

private theorem part1184_0 : Segment (row1184.fastSlot terminal1184) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1184_4 : Segment (row1184.fastSlot terminal1184) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1184_8 : Segment (row1184.fastSlot terminal1184) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1184_12 : Segment (row1184.fastSlot terminal1184) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1184_16 : Segment (row1184.fastSlot terminal1184) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1184_20 : Segment (row1184.fastSlot terminal1184) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1184_24 : Segment (row1184.fastSlot terminal1184) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1184_28 : Segment (row1184.fastSlot terminal1184) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1184_32 : Segment (row1184.fastSlot terminal1184) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1184_36 : Segment (row1184.fastSlot terminal1184) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1184_40 : Segment (row1184.fastSlot terminal1184) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1184_44 : Segment (row1184.fastSlot terminal1184) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1184_48 : Segment (row1184.fastSlot terminal1184) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1184_52 : Segment (row1184.fastSlot terminal1184) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1184_56 : Segment (row1184.fastSlot terminal1184) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1184_60 : Segment (row1184.fastSlot terminal1184) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1184 : row1184.run terminal1184 = true :=
  row1184.run_of_fast_segment (by decide) terminal1184 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1184_0 part1184_4) (combine part1184_8 part1184_12)) (combine (combine part1184_16 part1184_20) (combine part1184_24 part1184_28))) (combine (combine (combine part1184_32 part1184_36) (combine part1184_40 part1184_44)) (combine (combine part1184_48 part1184_52) (combine part1184_56 part1184_60))))

end Levine.RankThreeLowCharts
