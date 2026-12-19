import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data49

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1185 (_ : Nat) (_ : List Nat) := false

theorem tags1185 : row1185.agrees = true := by kernel_check_true

private theorem part1185_0 : Segment (row1185.fastSlot terminal1185) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1185_4 : Segment (row1185.fastSlot terminal1185) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1185_8 : Segment (row1185.fastSlot terminal1185) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1185_12 : Segment (row1185.fastSlot terminal1185) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1185_16 : Segment (row1185.fastSlot terminal1185) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1185_20 : Segment (row1185.fastSlot terminal1185) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1185_24 : Segment (row1185.fastSlot terminal1185) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1185_28 : Segment (row1185.fastSlot terminal1185) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1185_32 : Segment (row1185.fastSlot terminal1185) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1185_36 : Segment (row1185.fastSlot terminal1185) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1185_40 : Segment (row1185.fastSlot terminal1185) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1185_44 : Segment (row1185.fastSlot terminal1185) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1185_48 : Segment (row1185.fastSlot terminal1185) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1185_52 : Segment (row1185.fastSlot terminal1185) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1185_56 : Segment (row1185.fastSlot terminal1185) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1185_60 : Segment (row1185.fastSlot terminal1185) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1185 : row1185.run terminal1185 = true :=
  row1185.run_of_fast_segment (by decide) terminal1185 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1185_0 part1185_4) (combine part1185_8 part1185_12)) (combine (combine part1185_16 part1185_20) (combine part1185_24 part1185_28))) (combine (combine (combine part1185_32 part1185_36) (combine part1185_40 part1185_44)) (combine (combine part1185_48 part1185_52) (combine part1185_56 part1185_60))))

end Levine.RankThreeLowCharts
