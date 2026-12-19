import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data21

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal355 (_ : Nat) (_ : List Nat) := false

theorem tags355 : row355.agrees = true := by kernel_check_true

private theorem part355_0 : Segment (row355.fastSlot terminal355) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part355_4 : Segment (row355.fastSlot terminal355) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part355_8 : Segment (row355.fastSlot terminal355) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part355_12 : Segment (row355.fastSlot terminal355) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part355_16 : Segment (row355.fastSlot terminal355) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part355_20 : Segment (row355.fastSlot terminal355) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part355_24 : Segment (row355.fastSlot terminal355) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part355_28 : Segment (row355.fastSlot terminal355) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part355_32 : Segment (row355.fastSlot terminal355) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part355_36 : Segment (row355.fastSlot terminal355) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part355_40 : Segment (row355.fastSlot terminal355) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part355_44 : Segment (row355.fastSlot terminal355) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part355_48 : Segment (row355.fastSlot terminal355) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part355_52 : Segment (row355.fastSlot terminal355) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part355_56 : Segment (row355.fastSlot terminal355) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part355_60 : Segment (row355.fastSlot terminal355) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay355 : row355.run terminal355 = true :=
  row355.run_of_fast_segment (by decide) terminal355 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part355_0 part355_4) (combine part355_8 part355_12)) (combine (combine part355_16 part355_20) (combine part355_24 part355_28))) (combine (combine (combine part355_32 part355_36) (combine part355_40 part355_44)) (combine (combine part355_48 part355_52) (combine part355_56 part355_60))))

end Levine.RankThreeLowCharts
