import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data20

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal339 (_ : Nat) (_ : List Nat) := false

theorem tags339 : row339.agrees = true := by kernel_check_true

private theorem part339_0 : Segment (row339.fastSlot terminal339) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part339_4 : Segment (row339.fastSlot terminal339) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part339_8 : Segment (row339.fastSlot terminal339) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part339_12 : Segment (row339.fastSlot terminal339) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part339_16 : Segment (row339.fastSlot terminal339) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part339_20 : Segment (row339.fastSlot terminal339) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part339_24 : Segment (row339.fastSlot terminal339) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part339_28 : Segment (row339.fastSlot terminal339) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part339_32 : Segment (row339.fastSlot terminal339) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part339_36 : Segment (row339.fastSlot terminal339) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part339_40 : Segment (row339.fastSlot terminal339) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part339_44 : Segment (row339.fastSlot terminal339) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part339_48 : Segment (row339.fastSlot terminal339) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part339_52 : Segment (row339.fastSlot terminal339) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part339_56 : Segment (row339.fastSlot terminal339) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part339_60 : Segment (row339.fastSlot terminal339) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay339 : row339.run terminal339 = true :=
  row339.run_of_fast_segment (by decide) terminal339 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part339_0 part339_4) (combine part339_8 part339_12)) (combine (combine part339_16 part339_20) (combine part339_24 part339_28))) (combine (combine (combine part339_32 part339_36) (combine part339_40 part339_44)) (combine (combine part339_48 part339_52) (combine part339_56 part339_60))))

end Levine.RankThreeLowCharts
