import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data43

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal922 (_ : Nat) (_ : List Nat) := false

theorem tags922 : row922.agrees = true := by kernel_check_true

private theorem part922_0 : Segment (row922.fastSlot terminal922) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part922_4 : Segment (row922.fastSlot terminal922) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part922_8 : Segment (row922.fastSlot terminal922) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part922_12 : Segment (row922.fastSlot terminal922) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part922_16 : Segment (row922.fastSlot terminal922) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part922_20 : Segment (row922.fastSlot terminal922) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part922_24 : Segment (row922.fastSlot terminal922) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part922_28 : Segment (row922.fastSlot terminal922) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part922_32 : Segment (row922.fastSlot terminal922) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part922_36 : Segment (row922.fastSlot terminal922) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part922_40 : Segment (row922.fastSlot terminal922) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part922_44 : Segment (row922.fastSlot terminal922) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part922_48 : Segment (row922.fastSlot terminal922) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part922_52 : Segment (row922.fastSlot terminal922) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part922_56 : Segment (row922.fastSlot terminal922) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part922_60 : Segment (row922.fastSlot terminal922) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay922 : row922.run terminal922 = true :=
  row922.run_of_fast_segment (by decide) terminal922 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part922_0 part922_4) (combine part922_8 part922_12)) (combine (combine part922_16 part922_20) (combine part922_24 part922_28))) (combine (combine (combine part922_32 part922_36) (combine part922_40 part922_44)) (combine (combine part922_48 part922_52) (combine part922_56 part922_60))))

end Levine.RankThreeLowCharts
