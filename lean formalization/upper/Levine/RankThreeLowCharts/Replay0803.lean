import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data40

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal803 (_ : Nat) (_ : List Nat) := false

theorem tags803 : row803.agrees = true := by kernel_check_true

private theorem part803_0 : Segment (row803.fastSlot terminal803) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part803_4 : Segment (row803.fastSlot terminal803) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part803_8 : Segment (row803.fastSlot terminal803) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part803_12 : Segment (row803.fastSlot terminal803) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part803_16 : Segment (row803.fastSlot terminal803) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part803_20 : Segment (row803.fastSlot terminal803) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part803_24 : Segment (row803.fastSlot terminal803) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part803_28 : Segment (row803.fastSlot terminal803) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part803_32 : Segment (row803.fastSlot terminal803) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part803_36 : Segment (row803.fastSlot terminal803) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part803_40 : Segment (row803.fastSlot terminal803) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part803_44 : Segment (row803.fastSlot terminal803) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part803_48 : Segment (row803.fastSlot terminal803) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part803_52 : Segment (row803.fastSlot terminal803) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part803_56 : Segment (row803.fastSlot terminal803) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part803_60 : Segment (row803.fastSlot terminal803) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay803 : row803.run terminal803 = true :=
  row803.run_of_fast_segment (by decide) terminal803 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part803_0 part803_4) (combine part803_8 part803_12)) (combine (combine part803_16 part803_20) (combine part803_24 part803_28))) (combine (combine (combine part803_32 part803_36) (combine part803_40 part803_44)) (combine (combine part803_48 part803_52) (combine part803_56 part803_60))))

end Levine.RankThreeLowCharts
