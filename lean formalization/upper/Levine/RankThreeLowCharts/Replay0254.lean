import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data14

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal254 (_ : Nat) (_ : List Nat) := false

theorem tags254 : row254.agrees = true := by kernel_check_true

private theorem part254_0 : Segment (row254.fastSlot terminal254) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part254_4 : Segment (row254.fastSlot terminal254) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part254_8 : Segment (row254.fastSlot terminal254) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part254_12 : Segment (row254.fastSlot terminal254) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part254_16 : Segment (row254.fastSlot terminal254) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part254_20 : Segment (row254.fastSlot terminal254) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part254_24 : Segment (row254.fastSlot terminal254) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part254_28 : Segment (row254.fastSlot terminal254) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part254_32 : Segment (row254.fastSlot terminal254) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part254_36 : Segment (row254.fastSlot terminal254) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part254_40 : Segment (row254.fastSlot terminal254) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part254_44 : Segment (row254.fastSlot terminal254) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part254_48 : Segment (row254.fastSlot terminal254) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part254_52 : Segment (row254.fastSlot terminal254) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part254_56 : Segment (row254.fastSlot terminal254) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part254_60 : Segment (row254.fastSlot terminal254) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay254 : row254.run terminal254 = true :=
  row254.run_of_fast_segment (by decide) terminal254 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part254_0 part254_4) (combine part254_8 part254_12)) (combine (combine part254_16 part254_20) (combine part254_24 part254_28))) (combine (combine (combine part254_32 part254_36) (combine part254_40 part254_44)) (combine (combine part254_48 part254_52) (combine part254_56 part254_60))))

end Levine.RankThreeLowCharts
