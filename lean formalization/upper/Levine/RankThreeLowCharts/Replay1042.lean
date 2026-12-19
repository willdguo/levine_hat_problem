import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data46

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1042 (_ : Nat) (_ : List Nat) := false

theorem tags1042 : row1042.agrees = true := by kernel_check_true

private theorem part1042_0 : Segment (row1042.fastSlot terminal1042) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1042_4 : Segment (row1042.fastSlot terminal1042) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1042_8 : Segment (row1042.fastSlot terminal1042) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1042_12 : Segment (row1042.fastSlot terminal1042) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1042_16 : Segment (row1042.fastSlot terminal1042) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1042_20 : Segment (row1042.fastSlot terminal1042) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1042_24 : Segment (row1042.fastSlot terminal1042) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1042_28 : Segment (row1042.fastSlot terminal1042) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1042_32 : Segment (row1042.fastSlot terminal1042) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1042_36 : Segment (row1042.fastSlot terminal1042) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1042_40 : Segment (row1042.fastSlot terminal1042) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1042_44 : Segment (row1042.fastSlot terminal1042) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1042_48 : Segment (row1042.fastSlot terminal1042) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1042_52 : Segment (row1042.fastSlot terminal1042) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1042_56 : Segment (row1042.fastSlot terminal1042) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1042_60 : Segment (row1042.fastSlot terminal1042) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1042 : row1042.run terminal1042 = true :=
  row1042.run_of_fast_segment (by decide) terminal1042 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1042_0 part1042_4) (combine part1042_8 part1042_12)) (combine (combine part1042_16 part1042_20) (combine part1042_24 part1042_28))) (combine (combine (combine part1042_32 part1042_36) (combine part1042_40 part1042_44)) (combine (combine part1042_48 part1042_52) (combine part1042_56 part1042_60))))

end Levine.RankThreeLowCharts
