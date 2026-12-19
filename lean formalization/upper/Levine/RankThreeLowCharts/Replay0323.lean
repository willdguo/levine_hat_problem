import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data19

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal323 (_ : Nat) (_ : List Nat) := false

theorem tags323 : row323.agrees = true := by kernel_check_true

private theorem part323_0 : Segment (row323.fastSlot terminal323) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part323_4 : Segment (row323.fastSlot terminal323) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part323_8 : Segment (row323.fastSlot terminal323) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part323_12 : Segment (row323.fastSlot terminal323) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part323_16 : Segment (row323.fastSlot terminal323) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part323_20 : Segment (row323.fastSlot terminal323) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part323_24 : Segment (row323.fastSlot terminal323) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part323_28 : Segment (row323.fastSlot terminal323) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part323_32 : Segment (row323.fastSlot terminal323) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part323_36 : Segment (row323.fastSlot terminal323) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part323_40 : Segment (row323.fastSlot terminal323) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part323_44 : Segment (row323.fastSlot terminal323) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part323_48 : Segment (row323.fastSlot terminal323) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part323_52 : Segment (row323.fastSlot terminal323) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part323_56 : Segment (row323.fastSlot terminal323) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part323_60 : Segment (row323.fastSlot terminal323) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay323 : row323.run terminal323 = true :=
  row323.run_of_fast_segment (by decide) terminal323 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part323_0 part323_4) (combine part323_8 part323_12)) (combine (combine part323_16 part323_20) (combine part323_24 part323_28))) (combine (combine (combine part323_32 part323_36) (combine part323_40 part323_44)) (combine (combine part323_48 part323_52) (combine part323_56 part323_60))))

end Levine.RankThreeLowCharts
