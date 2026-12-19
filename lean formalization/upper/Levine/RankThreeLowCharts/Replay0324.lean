import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data19

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal324 (_ : Nat) (_ : List Nat) := false

theorem tags324 : row324.agrees = true := by kernel_check_true

private theorem part324_0 : Segment (row324.fastSlot terminal324) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part324_4 : Segment (row324.fastSlot terminal324) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part324_8 : Segment (row324.fastSlot terminal324) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part324_12 : Segment (row324.fastSlot terminal324) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part324_16 : Segment (row324.fastSlot terminal324) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part324_20 : Segment (row324.fastSlot terminal324) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part324_24 : Segment (row324.fastSlot terminal324) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part324_28 : Segment (row324.fastSlot terminal324) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part324_32 : Segment (row324.fastSlot terminal324) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part324_36 : Segment (row324.fastSlot terminal324) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part324_40 : Segment (row324.fastSlot terminal324) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part324_44 : Segment (row324.fastSlot terminal324) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part324_48 : Segment (row324.fastSlot terminal324) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part324_52 : Segment (row324.fastSlot terminal324) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part324_56 : Segment (row324.fastSlot terminal324) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part324_60 : Segment (row324.fastSlot terminal324) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay324 : row324.run terminal324 = true :=
  row324.run_of_fast_segment (by decide) terminal324 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part324_0 part324_4) (combine part324_8 part324_12)) (combine (combine part324_16 part324_20) (combine part324_24 part324_28))) (combine (combine (combine part324_32 part324_36) (combine part324_40 part324_44)) (combine (combine part324_48 part324_52) (combine part324_56 part324_60))))

end Levine.RankThreeLowCharts
