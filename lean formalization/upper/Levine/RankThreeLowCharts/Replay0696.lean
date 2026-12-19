import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data38

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal696 (_ : Nat) (_ : List Nat) := false

theorem tags696 : row696.agrees = true := by kernel_check_true

private theorem part696_0 : Segment (row696.fastSlot terminal696) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part696_4 : Segment (row696.fastSlot terminal696) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part696_8 : Segment (row696.fastSlot terminal696) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part696_12 : Segment (row696.fastSlot terminal696) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part696_16 : Segment (row696.fastSlot terminal696) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part696_20 : Segment (row696.fastSlot terminal696) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part696_24 : Segment (row696.fastSlot terminal696) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part696_28 : Segment (row696.fastSlot terminal696) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part696_32 : Segment (row696.fastSlot terminal696) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part696_36 : Segment (row696.fastSlot terminal696) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part696_40 : Segment (row696.fastSlot terminal696) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part696_44 : Segment (row696.fastSlot terminal696) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part696_48 : Segment (row696.fastSlot terminal696) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part696_52 : Segment (row696.fastSlot terminal696) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part696_56 : Segment (row696.fastSlot terminal696) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part696_60 : Segment (row696.fastSlot terminal696) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay696 : row696.run terminal696 = true :=
  row696.run_of_fast_segment (by decide) terminal696 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part696_0 part696_4) (combine part696_8 part696_12)) (combine (combine part696_16 part696_20) (combine part696_24 part696_28))) (combine (combine (combine part696_32 part696_36) (combine part696_40 part696_44)) (combine (combine part696_48 part696_52) (combine part696_56 part696_60))))

end Levine.RankThreeLowCharts
