import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data01

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal18 (_ : Nat) (_ : List Nat) := false

theorem tags18 : row18.agrees = true := by kernel_check_true

private theorem part18_0 : Segment (row18.fastSlot terminal18) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part18_4 : Segment (row18.fastSlot terminal18) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part18_8 : Segment (row18.fastSlot terminal18) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part18_12 : Segment (row18.fastSlot terminal18) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part18_16 : Segment (row18.fastSlot terminal18) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part18_20 : Segment (row18.fastSlot terminal18) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part18_24 : Segment (row18.fastSlot terminal18) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part18_28 : Segment (row18.fastSlot terminal18) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part18_32 : Segment (row18.fastSlot terminal18) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part18_36 : Segment (row18.fastSlot terminal18) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part18_40 : Segment (row18.fastSlot terminal18) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part18_44 : Segment (row18.fastSlot terminal18) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part18_48 : Segment (row18.fastSlot terminal18) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part18_52 : Segment (row18.fastSlot terminal18) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part18_56 : Segment (row18.fastSlot terminal18) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part18_60 : Segment (row18.fastSlot terminal18) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay18 : row18.run terminal18 = true :=
  row18.run_of_fast_segment (by decide) terminal18 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part18_0 part18_4) (combine part18_8 part18_12)) (combine (combine part18_16 part18_20) (combine part18_24 part18_28))) (combine (combine (combine part18_32 part18_36) (combine part18_40 part18_44)) (combine (combine part18_48 part18_52) (combine part18_56 part18_60))))

end Levine.RankThreeLowCharts
