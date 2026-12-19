import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data30

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal517 (_ : Nat) (_ : List Nat) := false

theorem tags517 : row517.agrees = true := by kernel_check_true

private theorem part517_0 : Segment (row517.fastSlot terminal517) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part517_4 : Segment (row517.fastSlot terminal517) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part517_8 : Segment (row517.fastSlot terminal517) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part517_12 : Segment (row517.fastSlot terminal517) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part517_16 : Segment (row517.fastSlot terminal517) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part517_20 : Segment (row517.fastSlot terminal517) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part517_24 : Segment (row517.fastSlot terminal517) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part517_28 : Segment (row517.fastSlot terminal517) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part517_32 : Segment (row517.fastSlot terminal517) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part517_36 : Segment (row517.fastSlot terminal517) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part517_40 : Segment (row517.fastSlot terminal517) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part517_44 : Segment (row517.fastSlot terminal517) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part517_48 : Segment (row517.fastSlot terminal517) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part517_52 : Segment (row517.fastSlot terminal517) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part517_56 : Segment (row517.fastSlot terminal517) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part517_60 : Segment (row517.fastSlot terminal517) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay517 : row517.run terminal517 = true :=
  row517.run_of_fast_segment (by decide) terminal517 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part517_0 part517_4) (combine part517_8 part517_12)) (combine (combine part517_16 part517_20) (combine part517_24 part517_28))) (combine (combine (combine part517_32 part517_36) (combine part517_40 part517_44)) (combine (combine part517_48 part517_52) (combine part517_56 part517_60))))

end Levine.RankThreeLowCharts
