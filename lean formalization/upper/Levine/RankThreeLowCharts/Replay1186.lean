import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data49

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1186 (_ : Nat) (_ : List Nat) := false

theorem tags1186 : row1186.agrees = true := by kernel_check_true

private theorem part1186_0 : Segment (row1186.fastSlot terminal1186) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1186_4 : Segment (row1186.fastSlot terminal1186) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1186_8 : Segment (row1186.fastSlot terminal1186) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1186_12 : Segment (row1186.fastSlot terminal1186) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1186_16 : Segment (row1186.fastSlot terminal1186) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1186_20 : Segment (row1186.fastSlot terminal1186) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1186_24 : Segment (row1186.fastSlot terminal1186) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1186_28 : Segment (row1186.fastSlot terminal1186) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1186_32 : Segment (row1186.fastSlot terminal1186) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1186_36 : Segment (row1186.fastSlot terminal1186) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1186_40 : Segment (row1186.fastSlot terminal1186) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1186_44 : Segment (row1186.fastSlot terminal1186) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1186_48 : Segment (row1186.fastSlot terminal1186) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1186_52 : Segment (row1186.fastSlot terminal1186) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1186_56 : Segment (row1186.fastSlot terminal1186) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1186_60 : Segment (row1186.fastSlot terminal1186) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1186 : row1186.run terminal1186 = true :=
  row1186.run_of_fast_segment (by decide) terminal1186 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1186_0 part1186_4) (combine part1186_8 part1186_12)) (combine (combine part1186_16 part1186_20) (combine part1186_24 part1186_28))) (combine (combine (combine part1186_32 part1186_36) (combine part1186_40 part1186_44)) (combine (combine part1186_48 part1186_52) (combine part1186_56 part1186_60))))

end Levine.RankThreeLowCharts
