import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data05

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal76 (_ : Nat) (_ : List Nat) := false

theorem tags76 : row76.agrees = true := by kernel_check_true

private theorem part76_0 : Segment (row76.fastSlot terminal76) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part76_4 : Segment (row76.fastSlot terminal76) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part76_8 : Segment (row76.fastSlot terminal76) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part76_12 : Segment (row76.fastSlot terminal76) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part76_16 : Segment (row76.fastSlot terminal76) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part76_20 : Segment (row76.fastSlot terminal76) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part76_24 : Segment (row76.fastSlot terminal76) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part76_28 : Segment (row76.fastSlot terminal76) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part76_32 : Segment (row76.fastSlot terminal76) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part76_36 : Segment (row76.fastSlot terminal76) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part76_40 : Segment (row76.fastSlot terminal76) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part76_44 : Segment (row76.fastSlot terminal76) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part76_48 : Segment (row76.fastSlot terminal76) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part76_52 : Segment (row76.fastSlot terminal76) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part76_56 : Segment (row76.fastSlot terminal76) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part76_60 : Segment (row76.fastSlot terminal76) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay76 : row76.run terminal76 = true :=
  row76.run_of_fast_segment (by decide) terminal76 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part76_0 part76_4) (combine part76_8 part76_12)) (combine (combine part76_16 part76_20) (combine part76_24 part76_28))) (combine (combine (combine part76_32 part76_36) (combine part76_40 part76_44)) (combine (combine part76_48 part76_52) (combine part76_56 part76_60))))

end Levine.RankThreeLowCharts
