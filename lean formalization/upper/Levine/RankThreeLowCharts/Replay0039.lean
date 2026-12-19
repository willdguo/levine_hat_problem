import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data02

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal39 (_ : Nat) (_ : List Nat) := false

theorem tags39 : row39.agrees = true := by kernel_check_true

private theorem part39_0 : Segment (row39.fastSlot terminal39) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part39_4 : Segment (row39.fastSlot terminal39) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part39_8 : Segment (row39.fastSlot terminal39) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part39_12 : Segment (row39.fastSlot terminal39) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part39_16 : Segment (row39.fastSlot terminal39) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part39_20 : Segment (row39.fastSlot terminal39) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part39_24 : Segment (row39.fastSlot terminal39) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part39_28 : Segment (row39.fastSlot terminal39) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part39_32 : Segment (row39.fastSlot terminal39) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part39_36 : Segment (row39.fastSlot terminal39) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part39_40 : Segment (row39.fastSlot terminal39) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part39_44 : Segment (row39.fastSlot terminal39) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part39_48 : Segment (row39.fastSlot terminal39) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part39_52 : Segment (row39.fastSlot terminal39) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part39_56 : Segment (row39.fastSlot terminal39) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part39_60 : Segment (row39.fastSlot terminal39) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay39 : row39.run terminal39 = true :=
  row39.run_of_fast_segment (by decide) terminal39 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part39_0 part39_4) (combine part39_8 part39_12)) (combine (combine part39_16 part39_20) (combine part39_24 part39_28))) (combine (combine (combine part39_32 part39_36) (combine part39_40 part39_44)) (combine (combine part39_48 part39_52) (combine part39_56 part39_60))))

end Levine.RankThreeLowCharts
