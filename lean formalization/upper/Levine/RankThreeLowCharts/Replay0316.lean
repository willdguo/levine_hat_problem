import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data18

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal316 (_ : Nat) (_ : List Nat) := false

theorem tags316 : row316.agrees = true := by kernel_check_true

private theorem part316_0 : Segment (row316.fastSlot terminal316) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part316_4 : Segment (row316.fastSlot terminal316) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part316_8 : Segment (row316.fastSlot terminal316) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part316_12 : Segment (row316.fastSlot terminal316) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part316_16 : Segment (row316.fastSlot terminal316) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part316_20 : Segment (row316.fastSlot terminal316) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part316_24 : Segment (row316.fastSlot terminal316) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part316_28 : Segment (row316.fastSlot terminal316) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part316_32 : Segment (row316.fastSlot terminal316) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part316_36 : Segment (row316.fastSlot terminal316) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part316_40 : Segment (row316.fastSlot terminal316) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part316_44 : Segment (row316.fastSlot terminal316) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part316_48 : Segment (row316.fastSlot terminal316) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part316_52 : Segment (row316.fastSlot terminal316) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part316_56 : Segment (row316.fastSlot terminal316) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part316_60 : Segment (row316.fastSlot terminal316) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay316 : row316.run terminal316 = true :=
  row316.run_of_fast_segment (by decide) terminal316 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part316_0 part316_4) (combine part316_8 part316_12)) (combine (combine part316_16 part316_20) (combine part316_24 part316_28))) (combine (combine (combine part316_32 part316_36) (combine part316_40 part316_44)) (combine (combine part316_48 part316_52) (combine part316_56 part316_60))))

end Levine.RankThreeLowCharts
