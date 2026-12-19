import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data04

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal69 (_ : Nat) (_ : List Nat) := false

theorem tags69 : row69.agrees = true := by kernel_check_true

private theorem part69_0 : Segment (row69.fastSlot terminal69) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part69_4 : Segment (row69.fastSlot terminal69) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part69_8 : Segment (row69.fastSlot terminal69) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part69_12 : Segment (row69.fastSlot terminal69) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part69_16 : Segment (row69.fastSlot terminal69) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part69_20 : Segment (row69.fastSlot terminal69) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part69_24 : Segment (row69.fastSlot terminal69) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part69_28 : Segment (row69.fastSlot terminal69) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part69_32 : Segment (row69.fastSlot terminal69) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part69_36 : Segment (row69.fastSlot terminal69) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part69_40 : Segment (row69.fastSlot terminal69) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part69_44 : Segment (row69.fastSlot terminal69) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part69_48 : Segment (row69.fastSlot terminal69) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part69_52 : Segment (row69.fastSlot terminal69) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part69_56 : Segment (row69.fastSlot terminal69) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part69_60 : Segment (row69.fastSlot terminal69) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay69 : row69.run terminal69 = true :=
  row69.run_of_fast_segment (by decide) terminal69 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part69_0 part69_4) (combine part69_8 part69_12)) (combine (combine part69_16 part69_20) (combine part69_24 part69_28))) (combine (combine (combine part69_32 part69_36) (combine part69_40 part69_44)) (combine (combine part69_48 part69_52) (combine part69_56 part69_60))))

end Levine.RankThreeLowCharts
