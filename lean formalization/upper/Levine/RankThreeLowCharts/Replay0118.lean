import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data08

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal118 (_ : Nat) (_ : List Nat) := false

theorem tags118 : row118.agrees = true := by kernel_check_true

private theorem part118_0 : Segment (row118.fastSlot terminal118) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part118_4 : Segment (row118.fastSlot terminal118) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part118_8 : Segment (row118.fastSlot terminal118) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part118_12 : Segment (row118.fastSlot terminal118) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part118_16 : Segment (row118.fastSlot terminal118) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part118_20 : Segment (row118.fastSlot terminal118) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part118_24 : Segment (row118.fastSlot terminal118) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part118_28 : Segment (row118.fastSlot terminal118) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part118_32 : Segment (row118.fastSlot terminal118) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part118_36 : Segment (row118.fastSlot terminal118) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part118_40 : Segment (row118.fastSlot terminal118) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part118_44 : Segment (row118.fastSlot terminal118) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part118_48 : Segment (row118.fastSlot terminal118) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part118_52 : Segment (row118.fastSlot terminal118) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part118_56 : Segment (row118.fastSlot terminal118) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part118_60 : Segment (row118.fastSlot terminal118) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay118 : row118.run terminal118 = true :=
  row118.run_of_fast_segment (by decide) terminal118 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part118_0 part118_4) (combine part118_8 part118_12)) (combine (combine part118_16 part118_20) (combine part118_24 part118_28))) (combine (combine (combine part118_32 part118_36) (combine part118_40 part118_44)) (combine (combine part118_48 part118_52) (combine part118_56 part118_60))))

end Levine.RankThreeLowCharts
