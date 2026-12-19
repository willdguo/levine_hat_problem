import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data06

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal93 (_ : Nat) (_ : List Nat) := false

theorem tags93 : row93.agrees = true := by kernel_check_true

private theorem part93_0 : Segment (row93.fastSlot terminal93) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part93_4 : Segment (row93.fastSlot terminal93) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part93_8 : Segment (row93.fastSlot terminal93) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part93_12 : Segment (row93.fastSlot terminal93) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part93_16 : Segment (row93.fastSlot terminal93) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part93_20 : Segment (row93.fastSlot terminal93) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part93_24 : Segment (row93.fastSlot terminal93) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part93_28 : Segment (row93.fastSlot terminal93) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part93_32 : Segment (row93.fastSlot terminal93) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part93_36 : Segment (row93.fastSlot terminal93) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part93_40 : Segment (row93.fastSlot terminal93) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part93_44 : Segment (row93.fastSlot terminal93) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part93_48 : Segment (row93.fastSlot terminal93) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part93_52 : Segment (row93.fastSlot terminal93) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part93_56 : Segment (row93.fastSlot terminal93) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part93_60 : Segment (row93.fastSlot terminal93) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay93 : row93.run terminal93 = true :=
  row93.run_of_fast_segment (by decide) terminal93 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part93_0 part93_4) (combine part93_8 part93_12)) (combine (combine part93_16 part93_20) (combine part93_24 part93_28))) (combine (combine (combine part93_32 part93_36) (combine part93_40 part93_44)) (combine (combine part93_48 part93_52) (combine part93_56 part93_60))))

end Levine.RankThreeLowCharts
