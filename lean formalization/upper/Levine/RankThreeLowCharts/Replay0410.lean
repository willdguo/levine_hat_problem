import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data24

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal410 (_ : Nat) (_ : List Nat) := false

theorem tags410 : row410.agrees = true := by kernel_check_true

private theorem part410_0 : Segment (row410.fastSlot terminal410) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part410_4 : Segment (row410.fastSlot terminal410) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part410_8 : Segment (row410.fastSlot terminal410) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part410_12 : Segment (row410.fastSlot terminal410) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part410_16 : Segment (row410.fastSlot terminal410) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part410_20 : Segment (row410.fastSlot terminal410) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part410_24 : Segment (row410.fastSlot terminal410) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part410_28 : Segment (row410.fastSlot terminal410) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part410_32 : Segment (row410.fastSlot terminal410) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part410_36 : Segment (row410.fastSlot terminal410) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part410_40 : Segment (row410.fastSlot terminal410) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part410_44 : Segment (row410.fastSlot terminal410) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part410_48 : Segment (row410.fastSlot terminal410) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part410_52 : Segment (row410.fastSlot terminal410) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part410_56 : Segment (row410.fastSlot terminal410) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part410_60 : Segment (row410.fastSlot terminal410) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay410 : row410.run terminal410 = true :=
  row410.run_of_fast_segment (by decide) terminal410 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part410_0 part410_4) (combine part410_8 part410_12)) (combine (combine part410_16 part410_20) (combine part410_24 part410_28))) (combine (combine (combine part410_32 part410_36) (combine part410_40 part410_44)) (combine (combine part410_48 part410_52) (combine part410_56 part410_60))))

end Levine.RankThreeLowCharts
