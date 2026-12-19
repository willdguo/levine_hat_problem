import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data08

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal122 (_ : Nat) (_ : List Nat) := false

theorem tags122 : row122.agrees = true := by kernel_check_true

private theorem part122_0 : Segment (row122.fastSlot terminal122) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part122_4 : Segment (row122.fastSlot terminal122) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part122_8 : Segment (row122.fastSlot terminal122) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part122_12 : Segment (row122.fastSlot terminal122) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part122_16 : Segment (row122.fastSlot terminal122) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part122_20 : Segment (row122.fastSlot terminal122) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part122_24 : Segment (row122.fastSlot terminal122) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part122_28 : Segment (row122.fastSlot terminal122) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part122_32 : Segment (row122.fastSlot terminal122) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part122_36 : Segment (row122.fastSlot terminal122) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part122_40 : Segment (row122.fastSlot terminal122) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part122_44 : Segment (row122.fastSlot terminal122) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part122_48 : Segment (row122.fastSlot terminal122) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part122_52 : Segment (row122.fastSlot terminal122) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part122_56 : Segment (row122.fastSlot terminal122) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part122_60 : Segment (row122.fastSlot terminal122) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay122 : row122.run terminal122 = true :=
  row122.run_of_fast_segment (by decide) terminal122 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part122_0 part122_4) (combine part122_8 part122_12)) (combine (combine part122_16 part122_20) (combine part122_24 part122_28))) (combine (combine (combine part122_32 part122_36) (combine part122_40 part122_44)) (combine (combine part122_48 part122_52) (combine part122_56 part122_60))))

end Levine.RankThreeLowCharts
