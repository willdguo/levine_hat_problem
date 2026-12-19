import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data23

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal383 (_ : Nat) (_ : List Nat) := false

theorem tags383 : row383.agrees = true := by kernel_check_true

private theorem part383_0 : Segment (row383.fastSlot terminal383) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part383_4 : Segment (row383.fastSlot terminal383) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part383_8 : Segment (row383.fastSlot terminal383) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part383_12 : Segment (row383.fastSlot terminal383) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part383_16 : Segment (row383.fastSlot terminal383) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part383_20 : Segment (row383.fastSlot terminal383) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part383_24 : Segment (row383.fastSlot terminal383) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part383_28 : Segment (row383.fastSlot terminal383) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part383_32 : Segment (row383.fastSlot terminal383) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part383_36 : Segment (row383.fastSlot terminal383) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part383_40 : Segment (row383.fastSlot terminal383) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part383_44 : Segment (row383.fastSlot terminal383) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part383_48 : Segment (row383.fastSlot terminal383) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part383_52 : Segment (row383.fastSlot terminal383) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part383_56 : Segment (row383.fastSlot terminal383) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part383_60 : Segment (row383.fastSlot terminal383) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay383 : row383.run terminal383 = true :=
  row383.run_of_fast_segment (by decide) terminal383 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part383_0 part383_4) (combine part383_8 part383_12)) (combine (combine part383_16 part383_20) (combine part383_24 part383_28))) (combine (combine (combine part383_32 part383_36) (combine part383_40 part383_44)) (combine (combine part383_48 part383_52) (combine part383_56 part383_60))))

end Levine.RankThreeLowCharts
