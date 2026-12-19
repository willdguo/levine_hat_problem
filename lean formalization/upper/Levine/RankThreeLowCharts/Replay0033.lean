import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data02

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal33 (_ : Nat) (_ : List Nat) := false

theorem tags33 : row33.agrees = true := by kernel_check_true

private theorem part33_0 : Segment (row33.fastSlot terminal33) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part33_4 : Segment (row33.fastSlot terminal33) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part33_8 : Segment (row33.fastSlot terminal33) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part33_12 : Segment (row33.fastSlot terminal33) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part33_16 : Segment (row33.fastSlot terminal33) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part33_20 : Segment (row33.fastSlot terminal33) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part33_24 : Segment (row33.fastSlot terminal33) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part33_28 : Segment (row33.fastSlot terminal33) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part33_32 : Segment (row33.fastSlot terminal33) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part33_36 : Segment (row33.fastSlot terminal33) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part33_40 : Segment (row33.fastSlot terminal33) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part33_44 : Segment (row33.fastSlot terminal33) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part33_48 : Segment (row33.fastSlot terminal33) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part33_52 : Segment (row33.fastSlot terminal33) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part33_56 : Segment (row33.fastSlot terminal33) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part33_60 : Segment (row33.fastSlot terminal33) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay33 : row33.run terminal33 = true :=
  row33.run_of_fast_segment (by decide) terminal33 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part33_0 part33_4) (combine part33_8 part33_12)) (combine (combine part33_16 part33_20) (combine part33_24 part33_28))) (combine (combine (combine part33_32 part33_36) (combine part33_40 part33_44)) (combine (combine part33_48 part33_52) (combine part33_56 part33_60))))

end Levine.RankThreeLowCharts
