import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data30

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal511 (_ : Nat) (_ : List Nat) := false

theorem tags511 : row511.agrees = true := by kernel_check_true

private theorem part511_0 : Segment (row511.fastSlot terminal511) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part511_4 : Segment (row511.fastSlot terminal511) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part511_8 : Segment (row511.fastSlot terminal511) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part511_12 : Segment (row511.fastSlot terminal511) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part511_16 : Segment (row511.fastSlot terminal511) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part511_20 : Segment (row511.fastSlot terminal511) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part511_24 : Segment (row511.fastSlot terminal511) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part511_28 : Segment (row511.fastSlot terminal511) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part511_32 : Segment (row511.fastSlot terminal511) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part511_36 : Segment (row511.fastSlot terminal511) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part511_40 : Segment (row511.fastSlot terminal511) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part511_44 : Segment (row511.fastSlot terminal511) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part511_48 : Segment (row511.fastSlot terminal511) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part511_52 : Segment (row511.fastSlot terminal511) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part511_56 : Segment (row511.fastSlot terminal511) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part511_60 : Segment (row511.fastSlot terminal511) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay511 : row511.run terminal511 = true :=
  row511.run_of_fast_segment (by decide) terminal511 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part511_0 part511_4) (combine part511_8 part511_12)) (combine (combine part511_16 part511_20) (combine part511_24 part511_28))) (combine (combine (combine part511_32 part511_36) (combine part511_40 part511_44)) (combine (combine part511_48 part511_52) (combine part511_56 part511_60))))

end Levine.RankThreeLowCharts
