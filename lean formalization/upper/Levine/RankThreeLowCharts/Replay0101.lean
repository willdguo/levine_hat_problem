import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data07

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal101 (_ : Nat) (_ : List Nat) := false

theorem tags101 : row101.agrees = true := by kernel_check_true

private theorem part101_0 : Segment (row101.fastSlot terminal101) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part101_4 : Segment (row101.fastSlot terminal101) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part101_8 : Segment (row101.fastSlot terminal101) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part101_12 : Segment (row101.fastSlot terminal101) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part101_16 : Segment (row101.fastSlot terminal101) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part101_20 : Segment (row101.fastSlot terminal101) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part101_24 : Segment (row101.fastSlot terminal101) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part101_28 : Segment (row101.fastSlot terminal101) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part101_32 : Segment (row101.fastSlot terminal101) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part101_36 : Segment (row101.fastSlot terminal101) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part101_40 : Segment (row101.fastSlot terminal101) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part101_44 : Segment (row101.fastSlot terminal101) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part101_48 : Segment (row101.fastSlot terminal101) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part101_52 : Segment (row101.fastSlot terminal101) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part101_56 : Segment (row101.fastSlot terminal101) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part101_60 : Segment (row101.fastSlot terminal101) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay101 : row101.run terminal101 = true :=
  row101.run_of_fast_segment (by decide) terminal101 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part101_0 part101_4) (combine part101_8 part101_12)) (combine (combine part101_16 part101_20) (combine part101_24 part101_28))) (combine (combine (combine part101_32 part101_36) (combine part101_40 part101_44)) (combine (combine part101_48 part101_52) (combine part101_56 part101_60))))

end Levine.RankThreeLowCharts
