import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data07

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal105 (_ : Nat) (_ : List Nat) := false

theorem tags105 : row105.agrees = true := by kernel_check_true

private theorem part105_0 : Segment (row105.fastSlot terminal105) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part105_4 : Segment (row105.fastSlot terminal105) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part105_8 : Segment (row105.fastSlot terminal105) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part105_12 : Segment (row105.fastSlot terminal105) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part105_16 : Segment (row105.fastSlot terminal105) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part105_20 : Segment (row105.fastSlot terminal105) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part105_24 : Segment (row105.fastSlot terminal105) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part105_28 : Segment (row105.fastSlot terminal105) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part105_32 : Segment (row105.fastSlot terminal105) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part105_36 : Segment (row105.fastSlot terminal105) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part105_40 : Segment (row105.fastSlot terminal105) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part105_44 : Segment (row105.fastSlot terminal105) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part105_48 : Segment (row105.fastSlot terminal105) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part105_52 : Segment (row105.fastSlot terminal105) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part105_56 : Segment (row105.fastSlot terminal105) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part105_60 : Segment (row105.fastSlot terminal105) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay105 : row105.run terminal105 = true :=
  row105.run_of_fast_segment (by decide) terminal105 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part105_0 part105_4) (combine part105_8 part105_12)) (combine (combine part105_16 part105_20) (combine part105_24 part105_28))) (combine (combine (combine part105_32 part105_36) (combine part105_40 part105_44)) (combine (combine part105_48 part105_52) (combine part105_56 part105_60))))

end Levine.RankThreeLowCharts
