import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data19

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal325 (_ : Nat) (_ : List Nat) := false

theorem tags325 : row325.agrees = true := by kernel_check_true

private theorem part325_0 : Segment (row325.fastSlot terminal325) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part325_4 : Segment (row325.fastSlot terminal325) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part325_8 : Segment (row325.fastSlot terminal325) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part325_12 : Segment (row325.fastSlot terminal325) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part325_16 : Segment (row325.fastSlot terminal325) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part325_20 : Segment (row325.fastSlot terminal325) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part325_24 : Segment (row325.fastSlot terminal325) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part325_28 : Segment (row325.fastSlot terminal325) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part325_32 : Segment (row325.fastSlot terminal325) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part325_36 : Segment (row325.fastSlot terminal325) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part325_40 : Segment (row325.fastSlot terminal325) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part325_44 : Segment (row325.fastSlot terminal325) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part325_48 : Segment (row325.fastSlot terminal325) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part325_52 : Segment (row325.fastSlot terminal325) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part325_56 : Segment (row325.fastSlot terminal325) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part325_60 : Segment (row325.fastSlot terminal325) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay325 : row325.run terminal325 = true :=
  row325.run_of_fast_segment (by decide) terminal325 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part325_0 part325_4) (combine part325_8 part325_12)) (combine (combine part325_16 part325_20) (combine part325_24 part325_28))) (combine (combine (combine part325_32 part325_36) (combine part325_40 part325_44)) (combine (combine part325_48 part325_52) (combine part325_56 part325_60))))

end Levine.RankThreeLowCharts
