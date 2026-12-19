import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data10

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal154 (_ : Nat) (_ : List Nat) := false

theorem tags154 : row154.agrees = true := by kernel_check_true

private theorem part154_0 : Segment (row154.fastSlot terminal154) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part154_4 : Segment (row154.fastSlot terminal154) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part154_8 : Segment (row154.fastSlot terminal154) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part154_12 : Segment (row154.fastSlot terminal154) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part154_16 : Segment (row154.fastSlot terminal154) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part154_20 : Segment (row154.fastSlot terminal154) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part154_24 : Segment (row154.fastSlot terminal154) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part154_28 : Segment (row154.fastSlot terminal154) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part154_32 : Segment (row154.fastSlot terminal154) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part154_36 : Segment (row154.fastSlot terminal154) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part154_40 : Segment (row154.fastSlot terminal154) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part154_44 : Segment (row154.fastSlot terminal154) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part154_48 : Segment (row154.fastSlot terminal154) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part154_52 : Segment (row154.fastSlot terminal154) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part154_56 : Segment (row154.fastSlot terminal154) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part154_60 : Segment (row154.fastSlot terminal154) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay154 : row154.run terminal154 = true :=
  row154.run_of_fast_segment (by decide) terminal154 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part154_0 part154_4) (combine part154_8 part154_12)) (combine (combine part154_16 part154_20) (combine part154_24 part154_28))) (combine (combine (combine part154_32 part154_36) (combine part154_40 part154_44)) (combine (combine part154_48 part154_52) (combine part154_56 part154_60))))

end Levine.RankThreeLowCharts
