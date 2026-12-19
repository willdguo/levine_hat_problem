import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data20

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal347 (_ : Nat) (_ : List Nat) := false

theorem tags347 : row347.agrees = true := by kernel_check_true

private theorem part347_0 : Segment (row347.fastSlot terminal347) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part347_4 : Segment (row347.fastSlot terminal347) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part347_8 : Segment (row347.fastSlot terminal347) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part347_12 : Segment (row347.fastSlot terminal347) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part347_16 : Segment (row347.fastSlot terminal347) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part347_20 : Segment (row347.fastSlot terminal347) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part347_24 : Segment (row347.fastSlot terminal347) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part347_28 : Segment (row347.fastSlot terminal347) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part347_32 : Segment (row347.fastSlot terminal347) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part347_36 : Segment (row347.fastSlot terminal347) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part347_40 : Segment (row347.fastSlot terminal347) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part347_44 : Segment (row347.fastSlot terminal347) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part347_48 : Segment (row347.fastSlot terminal347) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part347_52 : Segment (row347.fastSlot terminal347) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part347_56 : Segment (row347.fastSlot terminal347) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part347_60 : Segment (row347.fastSlot terminal347) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay347 : row347.run terminal347 = true :=
  row347.run_of_fast_segment (by decide) terminal347 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part347_0 part347_4) (combine part347_8 part347_12)) (combine (combine part347_16 part347_20) (combine part347_24 part347_28))) (combine (combine (combine part347_32 part347_36) (combine part347_40 part347_44)) (combine (combine part347_48 part347_52) (combine part347_56 part347_60))))

end Levine.RankThreeLowCharts
