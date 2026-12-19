import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data21

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal362 (_ : Nat) (_ : List Nat) := false

theorem tags362 : row362.agrees = true := by kernel_check_true

private theorem part362_0 : Segment (row362.fastSlot terminal362) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part362_4 : Segment (row362.fastSlot terminal362) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part362_8 : Segment (row362.fastSlot terminal362) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part362_12 : Segment (row362.fastSlot terminal362) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part362_16 : Segment (row362.fastSlot terminal362) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part362_20 : Segment (row362.fastSlot terminal362) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part362_24 : Segment (row362.fastSlot terminal362) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part362_28 : Segment (row362.fastSlot terminal362) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part362_32 : Segment (row362.fastSlot terminal362) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part362_36 : Segment (row362.fastSlot terminal362) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part362_40 : Segment (row362.fastSlot terminal362) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part362_44 : Segment (row362.fastSlot terminal362) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part362_48 : Segment (row362.fastSlot terminal362) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part362_52 : Segment (row362.fastSlot terminal362) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part362_56 : Segment (row362.fastSlot terminal362) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part362_60 : Segment (row362.fastSlot terminal362) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay362 : row362.run terminal362 = true :=
  row362.run_of_fast_segment (by decide) terminal362 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part362_0 part362_4) (combine part362_8 part362_12)) (combine (combine part362_16 part362_20) (combine part362_24 part362_28))) (combine (combine (combine part362_32 part362_36) (combine part362_40 part362_44)) (combine (combine part362_48 part362_52) (combine part362_56 part362_60))))

end Levine.RankThreeLowCharts
