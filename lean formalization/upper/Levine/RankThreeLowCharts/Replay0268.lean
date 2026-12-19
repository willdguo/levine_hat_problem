import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data15

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal268 (_ : Nat) (_ : List Nat) := false

theorem tags268 : row268.agrees = true := by kernel_check_true

private theorem part268_0 : Segment (row268.fastSlot terminal268) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part268_4 : Segment (row268.fastSlot terminal268) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part268_8 : Segment (row268.fastSlot terminal268) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part268_12 : Segment (row268.fastSlot terminal268) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part268_16 : Segment (row268.fastSlot terminal268) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part268_20 : Segment (row268.fastSlot terminal268) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part268_24 : Segment (row268.fastSlot terminal268) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part268_28 : Segment (row268.fastSlot terminal268) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part268_32 : Segment (row268.fastSlot terminal268) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part268_36 : Segment (row268.fastSlot terminal268) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part268_40 : Segment (row268.fastSlot terminal268) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part268_44 : Segment (row268.fastSlot terminal268) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part268_48 : Segment (row268.fastSlot terminal268) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part268_52 : Segment (row268.fastSlot terminal268) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part268_56 : Segment (row268.fastSlot terminal268) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part268_60 : Segment (row268.fastSlot terminal268) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay268 : row268.run terminal268 = true :=
  row268.run_of_fast_segment (by decide) terminal268 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part268_0 part268_4) (combine part268_8 part268_12)) (combine (combine part268_16 part268_20) (combine part268_24 part268_28))) (combine (combine (combine part268_32 part268_36) (combine part268_40 part268_44)) (combine (combine part268_48 part268_52) (combine part268_56 part268_60))))

end Levine.RankThreeLowCharts
