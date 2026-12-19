import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data41

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal824 (_ : Nat) (_ : List Nat) := false

theorem tags824 : row824.agrees = true := by kernel_check_true

private theorem part824_0 : Segment (row824.fastSlot terminal824) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part824_4 : Segment (row824.fastSlot terminal824) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part824_8 : Segment (row824.fastSlot terminal824) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part824_12 : Segment (row824.fastSlot terminal824) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part824_16 : Segment (row824.fastSlot terminal824) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part824_20 : Segment (row824.fastSlot terminal824) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part824_24 : Segment (row824.fastSlot terminal824) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part824_28 : Segment (row824.fastSlot terminal824) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part824_32 : Segment (row824.fastSlot terminal824) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part824_36 : Segment (row824.fastSlot terminal824) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part824_40 : Segment (row824.fastSlot terminal824) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part824_44 : Segment (row824.fastSlot terminal824) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part824_48 : Segment (row824.fastSlot terminal824) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part824_52 : Segment (row824.fastSlot terminal824) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part824_56 : Segment (row824.fastSlot terminal824) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part824_60 : Segment (row824.fastSlot terminal824) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay824 : row824.run terminal824 = true :=
  row824.run_of_fast_segment (by decide) terminal824 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part824_0 part824_4) (combine part824_8 part824_12)) (combine (combine part824_16 part824_20) (combine part824_24 part824_28))) (combine (combine (combine part824_32 part824_36) (combine part824_40 part824_44)) (combine (combine part824_48 part824_52) (combine part824_56 part824_60))))

end Levine.RankThreeLowCharts
