import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data21

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal357 (_ : Nat) (_ : List Nat) := false

theorem tags357 : row357.agrees = true := by kernel_check_true

private theorem part357_0 : Segment (row357.fastSlot terminal357) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part357_4 : Segment (row357.fastSlot terminal357) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part357_8 : Segment (row357.fastSlot terminal357) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part357_12 : Segment (row357.fastSlot terminal357) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part357_16 : Segment (row357.fastSlot terminal357) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part357_20 : Segment (row357.fastSlot terminal357) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part357_24 : Segment (row357.fastSlot terminal357) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part357_28 : Segment (row357.fastSlot terminal357) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part357_32 : Segment (row357.fastSlot terminal357) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part357_36 : Segment (row357.fastSlot terminal357) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part357_40 : Segment (row357.fastSlot terminal357) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part357_44 : Segment (row357.fastSlot terminal357) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part357_48 : Segment (row357.fastSlot terminal357) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part357_52 : Segment (row357.fastSlot terminal357) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part357_56 : Segment (row357.fastSlot terminal357) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part357_60 : Segment (row357.fastSlot terminal357) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay357 : row357.run terminal357 = true :=
  row357.run_of_fast_segment (by decide) terminal357 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part357_0 part357_4) (combine part357_8 part357_12)) (combine (combine part357_16 part357_20) (combine part357_24 part357_28))) (combine (combine (combine part357_32 part357_36) (combine part357_40 part357_44)) (combine (combine part357_48 part357_52) (combine part357_56 part357_60))))

end Levine.RankThreeLowCharts
