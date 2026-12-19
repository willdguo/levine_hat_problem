import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data00

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal11 (_ : Nat) (_ : List Nat) := false

theorem tags11 : row11.agrees = true := by kernel_check_true

private theorem part11_0 : Segment (row11.fastSlot terminal11) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part11_4 : Segment (row11.fastSlot terminal11) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part11_8 : Segment (row11.fastSlot terminal11) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part11_12 : Segment (row11.fastSlot terminal11) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part11_16 : Segment (row11.fastSlot terminal11) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part11_20 : Segment (row11.fastSlot terminal11) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part11_24 : Segment (row11.fastSlot terminal11) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part11_28 : Segment (row11.fastSlot terminal11) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part11_32 : Segment (row11.fastSlot terminal11) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part11_36 : Segment (row11.fastSlot terminal11) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part11_40 : Segment (row11.fastSlot terminal11) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part11_44 : Segment (row11.fastSlot terminal11) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part11_48 : Segment (row11.fastSlot terminal11) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part11_52 : Segment (row11.fastSlot terminal11) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part11_56 : Segment (row11.fastSlot terminal11) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part11_60 : Segment (row11.fastSlot terminal11) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay11 : row11.run terminal11 = true :=
  row11.run_of_fast_segment (by decide) terminal11 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part11_0 part11_4) (combine part11_8 part11_12)) (combine (combine part11_16 part11_20) (combine part11_24 part11_28))) (combine (combine (combine part11_32 part11_36) (combine part11_40 part11_44)) (combine (combine part11_48 part11_52) (combine part11_56 part11_60))))

end Levine.RankThreeLowCharts
