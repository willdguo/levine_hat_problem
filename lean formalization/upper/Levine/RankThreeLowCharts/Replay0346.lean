import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data20

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal346 (_ : Nat) (_ : List Nat) := false

theorem tags346 : row346.agrees = true := by kernel_check_true

private theorem part346_0 : Segment (row346.fastSlot terminal346) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part346_4 : Segment (row346.fastSlot terminal346) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part346_8 : Segment (row346.fastSlot terminal346) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part346_12 : Segment (row346.fastSlot terminal346) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part346_16 : Segment (row346.fastSlot terminal346) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part346_20 : Segment (row346.fastSlot terminal346) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part346_24 : Segment (row346.fastSlot terminal346) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part346_28 : Segment (row346.fastSlot terminal346) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part346_32 : Segment (row346.fastSlot terminal346) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part346_36 : Segment (row346.fastSlot terminal346) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part346_40 : Segment (row346.fastSlot terminal346) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part346_44 : Segment (row346.fastSlot terminal346) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part346_48 : Segment (row346.fastSlot terminal346) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part346_52 : Segment (row346.fastSlot terminal346) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part346_56 : Segment (row346.fastSlot terminal346) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part346_60 : Segment (row346.fastSlot terminal346) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay346 : row346.run terminal346 = true :=
  row346.run_of_fast_segment (by decide) terminal346 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part346_0 part346_4) (combine part346_8 part346_12)) (combine (combine part346_16 part346_20) (combine part346_24 part346_28))) (combine (combine (combine part346_32 part346_36) (combine part346_40 part346_44)) (combine (combine part346_48 part346_52) (combine part346_56 part346_60))))

end Levine.RankThreeLowCharts
