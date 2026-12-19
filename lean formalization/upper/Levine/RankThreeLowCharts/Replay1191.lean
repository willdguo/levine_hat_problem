import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data49

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1191 (_ : Nat) (_ : List Nat) := false

theorem tags1191 : row1191.agrees = true := by kernel_check_true

private theorem part1191_0 : Segment (row1191.fastSlot terminal1191) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1191_4 : Segment (row1191.fastSlot terminal1191) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1191_8 : Segment (row1191.fastSlot terminal1191) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1191_12 : Segment (row1191.fastSlot terminal1191) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1191_16 : Segment (row1191.fastSlot terminal1191) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1191_20 : Segment (row1191.fastSlot terminal1191) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1191_24 : Segment (row1191.fastSlot terminal1191) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1191_28 : Segment (row1191.fastSlot terminal1191) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1191_32 : Segment (row1191.fastSlot terminal1191) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1191_36 : Segment (row1191.fastSlot terminal1191) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1191_40 : Segment (row1191.fastSlot terminal1191) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1191_44 : Segment (row1191.fastSlot terminal1191) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1191_48 : Segment (row1191.fastSlot terminal1191) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1191_52 : Segment (row1191.fastSlot terminal1191) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1191_56 : Segment (row1191.fastSlot terminal1191) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1191_60 : Segment (row1191.fastSlot terminal1191) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1191 : row1191.run terminal1191 = true :=
  row1191.run_of_fast_segment (by decide) terminal1191 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1191_0 part1191_4) (combine part1191_8 part1191_12)) (combine (combine part1191_16 part1191_20) (combine part1191_24 part1191_28))) (combine (combine (combine part1191_32 part1191_36) (combine part1191_40 part1191_44)) (combine (combine part1191_48 part1191_52) (combine part1191_56 part1191_60))))

end Levine.RankThreeLowCharts
