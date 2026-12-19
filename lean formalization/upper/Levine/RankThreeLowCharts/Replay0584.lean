import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data34

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal584 (_ : Nat) (_ : List Nat) := false

theorem tags584 : row584.agrees = true := by kernel_check_true

private theorem part584_0 : Segment (row584.fastSlot terminal584) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part584_4 : Segment (row584.fastSlot terminal584) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part584_8 : Segment (row584.fastSlot terminal584) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part584_12 : Segment (row584.fastSlot terminal584) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part584_16 : Segment (row584.fastSlot terminal584) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part584_20 : Segment (row584.fastSlot terminal584) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part584_24 : Segment (row584.fastSlot terminal584) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part584_28 : Segment (row584.fastSlot terminal584) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part584_32 : Segment (row584.fastSlot terminal584) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part584_36 : Segment (row584.fastSlot terminal584) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part584_40 : Segment (row584.fastSlot terminal584) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part584_44 : Segment (row584.fastSlot terminal584) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part584_48 : Segment (row584.fastSlot terminal584) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part584_52 : Segment (row584.fastSlot terminal584) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part584_56 : Segment (row584.fastSlot terminal584) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part584_60 : Segment (row584.fastSlot terminal584) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay584 : row584.run terminal584 = true :=
  row584.run_of_fast_segment (by decide) terminal584 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part584_0 part584_4) (combine part584_8 part584_12)) (combine (combine part584_16 part584_20) (combine part584_24 part584_28))) (combine (combine (combine part584_32 part584_36) (combine part584_40 part584_44)) (combine (combine part584_48 part584_52) (combine part584_56 part584_60))))

end Levine.RankThreeLowCharts
