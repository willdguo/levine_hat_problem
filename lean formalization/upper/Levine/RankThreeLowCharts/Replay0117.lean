import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data08

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal117 (_ : Nat) (_ : List Nat) := false

theorem tags117 : row117.agrees = true := by kernel_check_true

private theorem part117_0 : Segment (row117.fastSlot terminal117) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part117_4 : Segment (row117.fastSlot terminal117) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part117_8 : Segment (row117.fastSlot terminal117) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part117_12 : Segment (row117.fastSlot terminal117) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part117_16 : Segment (row117.fastSlot terminal117) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part117_20 : Segment (row117.fastSlot terminal117) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part117_24 : Segment (row117.fastSlot terminal117) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part117_28 : Segment (row117.fastSlot terminal117) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part117_32 : Segment (row117.fastSlot terminal117) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part117_36 : Segment (row117.fastSlot terminal117) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part117_40 : Segment (row117.fastSlot terminal117) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part117_44 : Segment (row117.fastSlot terminal117) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part117_48 : Segment (row117.fastSlot terminal117) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part117_52 : Segment (row117.fastSlot terminal117) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part117_56 : Segment (row117.fastSlot terminal117) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part117_60 : Segment (row117.fastSlot terminal117) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay117 : row117.run terminal117 = true :=
  row117.run_of_fast_segment (by decide) terminal117 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part117_0 part117_4) (combine part117_8 part117_12)) (combine (combine part117_16 part117_20) (combine part117_24 part117_28))) (combine (combine (combine part117_32 part117_36) (combine part117_40 part117_44)) (combine (combine part117_48 part117_52) (combine part117_56 part117_60))))

end Levine.RankThreeLowCharts
