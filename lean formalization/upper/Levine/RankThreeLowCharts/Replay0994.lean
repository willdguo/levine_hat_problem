import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data44

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal994 (_ : Nat) (_ : List Nat) := false

theorem tags994 : row994.agrees = true := by kernel_check_true

private theorem part994_0 : Segment (row994.fastSlot terminal994) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part994_4 : Segment (row994.fastSlot terminal994) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part994_8 : Segment (row994.fastSlot terminal994) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part994_12 : Segment (row994.fastSlot terminal994) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part994_16 : Segment (row994.fastSlot terminal994) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part994_20 : Segment (row994.fastSlot terminal994) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part994_24 : Segment (row994.fastSlot terminal994) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part994_28 : Segment (row994.fastSlot terminal994) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part994_32 : Segment (row994.fastSlot terminal994) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part994_36 : Segment (row994.fastSlot terminal994) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part994_40 : Segment (row994.fastSlot terminal994) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part994_44 : Segment (row994.fastSlot terminal994) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part994_48 : Segment (row994.fastSlot terminal994) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part994_52 : Segment (row994.fastSlot terminal994) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part994_56 : Segment (row994.fastSlot terminal994) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part994_60 : Segment (row994.fastSlot terminal994) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay994 : row994.run terminal994 = true :=
  row994.run_of_fast_segment (by decide) terminal994 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part994_0 part994_4) (combine part994_8 part994_12)) (combine (combine part994_16 part994_20) (combine part994_24 part994_28))) (combine (combine (combine part994_32 part994_36) (combine part994_40 part994_44)) (combine (combine part994_48 part994_52) (combine part994_56 part994_60))))

end Levine.RankThreeLowCharts
