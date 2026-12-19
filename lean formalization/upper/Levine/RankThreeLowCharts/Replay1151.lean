import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data48

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1151 (_ : Nat) (_ : List Nat) := false

theorem tags1151 : row1151.agrees = true := by kernel_check_true

private theorem part1151_0 : Segment (row1151.fastSlot terminal1151) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1151_4 : Segment (row1151.fastSlot terminal1151) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1151_8 : Segment (row1151.fastSlot terminal1151) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1151_12 : Segment (row1151.fastSlot terminal1151) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1151_16 : Segment (row1151.fastSlot terminal1151) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1151_20 : Segment (row1151.fastSlot terminal1151) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1151_24 : Segment (row1151.fastSlot terminal1151) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1151_28 : Segment (row1151.fastSlot terminal1151) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1151_32 : Segment (row1151.fastSlot terminal1151) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1151_36 : Segment (row1151.fastSlot terminal1151) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1151_40 : Segment (row1151.fastSlot terminal1151) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1151_44 : Segment (row1151.fastSlot terminal1151) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1151_48 : Segment (row1151.fastSlot terminal1151) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1151_52 : Segment (row1151.fastSlot terminal1151) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1151_56 : Segment (row1151.fastSlot terminal1151) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1151_60 : Segment (row1151.fastSlot terminal1151) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1151 : row1151.run terminal1151 = true :=
  row1151.run_of_fast_segment (by decide) terminal1151 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1151_0 part1151_4) (combine part1151_8 part1151_12)) (combine (combine part1151_16 part1151_20) (combine part1151_24 part1151_28))) (combine (combine (combine part1151_32 part1151_36) (combine part1151_40 part1151_44)) (combine (combine part1151_48 part1151_52) (combine part1151_56 part1151_60))))

end Levine.RankThreeLowCharts
