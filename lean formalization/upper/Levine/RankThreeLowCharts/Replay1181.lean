import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data49

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1181 (_ : Nat) (_ : List Nat) := false

theorem tags1181 : row1181.agrees = true := by kernel_check_true

private theorem part1181_0 : Segment (row1181.fastSlot terminal1181) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1181_4 : Segment (row1181.fastSlot terminal1181) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1181_8 : Segment (row1181.fastSlot terminal1181) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1181_12 : Segment (row1181.fastSlot terminal1181) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1181_16 : Segment (row1181.fastSlot terminal1181) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1181_20 : Segment (row1181.fastSlot terminal1181) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1181_24 : Segment (row1181.fastSlot terminal1181) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1181_28 : Segment (row1181.fastSlot terminal1181) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1181_32 : Segment (row1181.fastSlot terminal1181) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1181_36 : Segment (row1181.fastSlot terminal1181) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1181_40 : Segment (row1181.fastSlot terminal1181) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1181_44 : Segment (row1181.fastSlot terminal1181) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1181_48 : Segment (row1181.fastSlot terminal1181) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1181_52 : Segment (row1181.fastSlot terminal1181) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1181_56 : Segment (row1181.fastSlot terminal1181) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1181_60 : Segment (row1181.fastSlot terminal1181) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1181 : row1181.run terminal1181 = true :=
  row1181.run_of_fast_segment (by decide) terminal1181 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1181_0 part1181_4) (combine part1181_8 part1181_12)) (combine (combine part1181_16 part1181_20) (combine part1181_24 part1181_28))) (combine (combine (combine part1181_32 part1181_36) (combine part1181_40 part1181_44)) (combine (combine part1181_48 part1181_52) (combine part1181_56 part1181_60))))

end Levine.RankThreeLowCharts
