import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data49

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1182 (_ : Nat) (_ : List Nat) := false

theorem tags1182 : row1182.agrees = true := by kernel_check_true

private theorem part1182_0 : Segment (row1182.fastSlot terminal1182) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1182_4 : Segment (row1182.fastSlot terminal1182) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1182_8 : Segment (row1182.fastSlot terminal1182) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1182_12 : Segment (row1182.fastSlot terminal1182) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1182_16 : Segment (row1182.fastSlot terminal1182) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1182_20 : Segment (row1182.fastSlot terminal1182) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1182_24 : Segment (row1182.fastSlot terminal1182) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1182_28 : Segment (row1182.fastSlot terminal1182) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1182_32 : Segment (row1182.fastSlot terminal1182) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1182_36 : Segment (row1182.fastSlot terminal1182) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1182_40 : Segment (row1182.fastSlot terminal1182) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1182_44 : Segment (row1182.fastSlot terminal1182) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1182_48 : Segment (row1182.fastSlot terminal1182) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1182_52 : Segment (row1182.fastSlot terminal1182) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1182_56 : Segment (row1182.fastSlot terminal1182) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1182_60 : Segment (row1182.fastSlot terminal1182) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1182 : row1182.run terminal1182 = true :=
  row1182.run_of_fast_segment (by decide) terminal1182 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1182_0 part1182_4) (combine part1182_8 part1182_12)) (combine (combine part1182_16 part1182_20) (combine part1182_24 part1182_28))) (combine (combine (combine part1182_32 part1182_36) (combine part1182_40 part1182_44)) (combine (combine part1182_48 part1182_52) (combine part1182_56 part1182_60))))

end Levine.RankThreeLowCharts
