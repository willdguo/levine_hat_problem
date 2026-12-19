import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data07

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal111 (_ : Nat) (_ : List Nat) := false

theorem tags111 : row111.agrees = true := by kernel_check_true

private theorem part111_0 : Segment (row111.fastSlot terminal111) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part111_4 : Segment (row111.fastSlot terminal111) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part111_8 : Segment (row111.fastSlot terminal111) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part111_12 : Segment (row111.fastSlot terminal111) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part111_16 : Segment (row111.fastSlot terminal111) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part111_20 : Segment (row111.fastSlot terminal111) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part111_24 : Segment (row111.fastSlot terminal111) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part111_28 : Segment (row111.fastSlot terminal111) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part111_32 : Segment (row111.fastSlot terminal111) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part111_36 : Segment (row111.fastSlot terminal111) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part111_40 : Segment (row111.fastSlot terminal111) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part111_44 : Segment (row111.fastSlot terminal111) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part111_48 : Segment (row111.fastSlot terminal111) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part111_52 : Segment (row111.fastSlot terminal111) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part111_56 : Segment (row111.fastSlot terminal111) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part111_60 : Segment (row111.fastSlot terminal111) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay111 : row111.run terminal111 = true :=
  row111.run_of_fast_segment (by decide) terminal111 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part111_0 part111_4) (combine part111_8 part111_12)) (combine (combine part111_16 part111_20) (combine part111_24 part111_28))) (combine (combine (combine part111_32 part111_36) (combine part111_40 part111_44)) (combine (combine part111_48 part111_52) (combine part111_56 part111_60))))

end Levine.RankThreeLowCharts
