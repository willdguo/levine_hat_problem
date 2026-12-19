import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data19

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal329 (_ : Nat) (_ : List Nat) := false

theorem tags329 : row329.agrees = true := by kernel_check_true

private theorem part329_0 : Segment (row329.fastSlot terminal329) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part329_4 : Segment (row329.fastSlot terminal329) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part329_8 : Segment (row329.fastSlot terminal329) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part329_12 : Segment (row329.fastSlot terminal329) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part329_16 : Segment (row329.fastSlot terminal329) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part329_20 : Segment (row329.fastSlot terminal329) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part329_24 : Segment (row329.fastSlot terminal329) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part329_28 : Segment (row329.fastSlot terminal329) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part329_32 : Segment (row329.fastSlot terminal329) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part329_36 : Segment (row329.fastSlot terminal329) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part329_40 : Segment (row329.fastSlot terminal329) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part329_44 : Segment (row329.fastSlot terminal329) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part329_48 : Segment (row329.fastSlot terminal329) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part329_52 : Segment (row329.fastSlot terminal329) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part329_56 : Segment (row329.fastSlot terminal329) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part329_60 : Segment (row329.fastSlot terminal329) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay329 : row329.run terminal329 = true :=
  row329.run_of_fast_segment (by decide) terminal329 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part329_0 part329_4) (combine part329_8 part329_12)) (combine (combine part329_16 part329_20) (combine part329_24 part329_28))) (combine (combine (combine part329_32 part329_36) (combine part329_40 part329_44)) (combine (combine part329_48 part329_52) (combine part329_56 part329_60))))

end Levine.RankThreeLowCharts
