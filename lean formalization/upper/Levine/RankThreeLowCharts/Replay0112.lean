import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data08

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal112 (_ : Nat) (_ : List Nat) := false

theorem tags112 : row112.agrees = true := by kernel_check_true

private theorem part112_0 : Segment (row112.fastSlot terminal112) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part112_4 : Segment (row112.fastSlot terminal112) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part112_8 : Segment (row112.fastSlot terminal112) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part112_12 : Segment (row112.fastSlot terminal112) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part112_16 : Segment (row112.fastSlot terminal112) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part112_20 : Segment (row112.fastSlot terminal112) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part112_24 : Segment (row112.fastSlot terminal112) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part112_28 : Segment (row112.fastSlot terminal112) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part112_32 : Segment (row112.fastSlot terminal112) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part112_36 : Segment (row112.fastSlot terminal112) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part112_40 : Segment (row112.fastSlot terminal112) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part112_44 : Segment (row112.fastSlot terminal112) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part112_48 : Segment (row112.fastSlot terminal112) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part112_52 : Segment (row112.fastSlot terminal112) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part112_56 : Segment (row112.fastSlot terminal112) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part112_60 : Segment (row112.fastSlot terminal112) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay112 : row112.run terminal112 = true :=
  row112.run_of_fast_segment (by decide) terminal112 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part112_0 part112_4) (combine part112_8 part112_12)) (combine (combine part112_16 part112_20) (combine part112_24 part112_28))) (combine (combine (combine part112_32 part112_36) (combine part112_40 part112_44)) (combine (combine part112_48 part112_52) (combine part112_56 part112_60))))

end Levine.RankThreeLowCharts
