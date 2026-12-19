import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data46

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1062 (_ : Nat) (_ : List Nat) := false

theorem tags1062 : row1062.agrees = true := by kernel_check_true

private theorem part1062_0 : Segment (row1062.fastSlot terminal1062) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1062_4 : Segment (row1062.fastSlot terminal1062) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1062_8 : Segment (row1062.fastSlot terminal1062) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1062_12 : Segment (row1062.fastSlot terminal1062) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1062_16 : Segment (row1062.fastSlot terminal1062) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1062_20 : Segment (row1062.fastSlot terminal1062) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1062_24 : Segment (row1062.fastSlot terminal1062) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1062_28 : Segment (row1062.fastSlot terminal1062) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1062_32 : Segment (row1062.fastSlot terminal1062) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1062_36 : Segment (row1062.fastSlot terminal1062) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1062_40 : Segment (row1062.fastSlot terminal1062) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1062_44 : Segment (row1062.fastSlot terminal1062) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1062_48 : Segment (row1062.fastSlot terminal1062) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1062_52 : Segment (row1062.fastSlot terminal1062) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1062_56 : Segment (row1062.fastSlot terminal1062) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1062_60 : Segment (row1062.fastSlot terminal1062) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1062 : row1062.run terminal1062 = true :=
  row1062.run_of_fast_segment (by decide) terminal1062 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1062_0 part1062_4) (combine part1062_8 part1062_12)) (combine (combine part1062_16 part1062_20) (combine part1062_24 part1062_28))) (combine (combine (combine part1062_32 part1062_36) (combine part1062_40 part1062_44)) (combine (combine part1062_48 part1062_52) (combine part1062_56 part1062_60))))

end Levine.RankThreeLowCharts
