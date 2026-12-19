import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data33

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal564 (_ : Nat) (_ : List Nat) := false

theorem tags564 : row564.agrees = true := by kernel_check_true

private theorem part564_0 : Segment (row564.fastSlot terminal564) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part564_4 : Segment (row564.fastSlot terminal564) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part564_8 : Segment (row564.fastSlot terminal564) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part564_12 : Segment (row564.fastSlot terminal564) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part564_16 : Segment (row564.fastSlot terminal564) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part564_20 : Segment (row564.fastSlot terminal564) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part564_24 : Segment (row564.fastSlot terminal564) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part564_28 : Segment (row564.fastSlot terminal564) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part564_32 : Segment (row564.fastSlot terminal564) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part564_36 : Segment (row564.fastSlot terminal564) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part564_40 : Segment (row564.fastSlot terminal564) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part564_44 : Segment (row564.fastSlot terminal564) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part564_48 : Segment (row564.fastSlot terminal564) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part564_52 : Segment (row564.fastSlot terminal564) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part564_56 : Segment (row564.fastSlot terminal564) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part564_60 : Segment (row564.fastSlot terminal564) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay564 : row564.run terminal564 = true :=
  row564.run_of_fast_segment (by decide) terminal564 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part564_0 part564_4) (combine part564_8 part564_12)) (combine (combine part564_16 part564_20) (combine part564_24 part564_28))) (combine (combine (combine part564_32 part564_36) (combine part564_40 part564_44)) (combine (combine part564_48 part564_52) (combine part564_56 part564_60))))

end Levine.RankThreeLowCharts
