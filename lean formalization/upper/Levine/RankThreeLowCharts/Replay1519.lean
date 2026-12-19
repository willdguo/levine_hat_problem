import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data54

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1519 (_ : Nat) (_ : List Nat) := false

theorem tags1519 : row1519.agrees = true := by kernel_check_true

private theorem part1519_0 : Segment (row1519.fastSlot terminal1519) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1519_4 : Segment (row1519.fastSlot terminal1519) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1519_8 : Segment (row1519.fastSlot terminal1519) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1519_12 : Segment (row1519.fastSlot terminal1519) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1519_16 : Segment (row1519.fastSlot terminal1519) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1519_20 : Segment (row1519.fastSlot terminal1519) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1519_24 : Segment (row1519.fastSlot terminal1519) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1519_28 : Segment (row1519.fastSlot terminal1519) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1519_32 : Segment (row1519.fastSlot terminal1519) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1519_36 : Segment (row1519.fastSlot terminal1519) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1519_40 : Segment (row1519.fastSlot terminal1519) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1519_44 : Segment (row1519.fastSlot terminal1519) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1519_48 : Segment (row1519.fastSlot terminal1519) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1519_52 : Segment (row1519.fastSlot terminal1519) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1519_56 : Segment (row1519.fastSlot terminal1519) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1519_60 : Segment (row1519.fastSlot terminal1519) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1519 : row1519.run terminal1519 = true :=
  row1519.run_of_fast_segment (by decide) terminal1519 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1519_0 part1519_4) (combine part1519_8 part1519_12)) (combine (combine part1519_16 part1519_20) (combine part1519_24 part1519_28))) (combine (combine (combine part1519_32 part1519_36) (combine part1519_40 part1519_44)) (combine (combine part1519_48 part1519_52) (combine part1519_56 part1519_60))))

end Levine.RankThreeLowCharts
