import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data26

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal444 (_ : Nat) (_ : List Nat) := false

theorem tags444 : row444.agrees = true := by kernel_check_true

private theorem part444_0 : Segment (row444.fastSlot terminal444) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part444_4 : Segment (row444.fastSlot terminal444) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part444_8 : Segment (row444.fastSlot terminal444) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part444_12 : Segment (row444.fastSlot terminal444) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part444_16 : Segment (row444.fastSlot terminal444) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part444_20 : Segment (row444.fastSlot terminal444) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part444_24 : Segment (row444.fastSlot terminal444) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part444_28 : Segment (row444.fastSlot terminal444) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part444_32 : Segment (row444.fastSlot terminal444) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part444_36 : Segment (row444.fastSlot terminal444) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part444_40 : Segment (row444.fastSlot terminal444) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part444_44 : Segment (row444.fastSlot terminal444) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part444_48 : Segment (row444.fastSlot terminal444) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part444_52 : Segment (row444.fastSlot terminal444) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part444_56 : Segment (row444.fastSlot terminal444) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part444_60 : Segment (row444.fastSlot terminal444) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay444 : row444.run terminal444 = true :=
  row444.run_of_fast_segment (by decide) terminal444 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part444_0 part444_4) (combine part444_8 part444_12)) (combine (combine part444_16 part444_20) (combine part444_24 part444_28))) (combine (combine (combine part444_32 part444_36) (combine part444_40 part444_44)) (combine (combine part444_48 part444_52) (combine part444_56 part444_60))))

end Levine.RankThreeLowCharts
