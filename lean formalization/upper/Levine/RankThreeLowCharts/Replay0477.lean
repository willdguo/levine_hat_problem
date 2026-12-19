import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data28

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal477 (_ : Nat) (_ : List Nat) := false

theorem tags477 : row477.agrees = true := by kernel_check_true

private theorem part477_0 : Segment (row477.fastSlot terminal477) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part477_4 : Segment (row477.fastSlot terminal477) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part477_8 : Segment (row477.fastSlot terminal477) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part477_12 : Segment (row477.fastSlot terminal477) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part477_16 : Segment (row477.fastSlot terminal477) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part477_20 : Segment (row477.fastSlot terminal477) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part477_24 : Segment (row477.fastSlot terminal477) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part477_28 : Segment (row477.fastSlot terminal477) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part477_32 : Segment (row477.fastSlot terminal477) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part477_36 : Segment (row477.fastSlot terminal477) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part477_40 : Segment (row477.fastSlot terminal477) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part477_44 : Segment (row477.fastSlot terminal477) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part477_48 : Segment (row477.fastSlot terminal477) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part477_52 : Segment (row477.fastSlot terminal477) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part477_56 : Segment (row477.fastSlot terminal477) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part477_60 : Segment (row477.fastSlot terminal477) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay477 : row477.run terminal477 = true :=
  row477.run_of_fast_segment (by decide) terminal477 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part477_0 part477_4) (combine part477_8 part477_12)) (combine (combine part477_16 part477_20) (combine part477_24 part477_28))) (combine (combine (combine part477_32 part477_36) (combine part477_40 part477_44)) (combine (combine part477_48 part477_52) (combine part477_56 part477_60))))

end Levine.RankThreeLowCharts
