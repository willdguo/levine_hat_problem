import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data34

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal604 (_ : Nat) (_ : List Nat) := false

theorem tags604 : row604.agrees = true := by kernel_check_true

private theorem part604_0 : Segment (row604.fastSlot terminal604) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part604_4 : Segment (row604.fastSlot terminal604) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part604_8 : Segment (row604.fastSlot terminal604) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part604_12 : Segment (row604.fastSlot terminal604) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part604_16 : Segment (row604.fastSlot terminal604) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part604_20 : Segment (row604.fastSlot terminal604) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part604_24 : Segment (row604.fastSlot terminal604) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part604_28 : Segment (row604.fastSlot terminal604) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part604_32 : Segment (row604.fastSlot terminal604) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part604_36 : Segment (row604.fastSlot terminal604) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part604_40 : Segment (row604.fastSlot terminal604) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part604_44 : Segment (row604.fastSlot terminal604) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part604_48 : Segment (row604.fastSlot terminal604) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part604_52 : Segment (row604.fastSlot terminal604) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part604_56 : Segment (row604.fastSlot terminal604) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part604_60 : Segment (row604.fastSlot terminal604) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay604 : row604.run terminal604 = true :=
  row604.run_of_fast_segment (by decide) terminal604 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part604_0 part604_4) (combine part604_8 part604_12)) (combine (combine part604_16 part604_20) (combine part604_24 part604_28))) (combine (combine (combine part604_32 part604_36) (combine part604_40 part604_44)) (combine (combine part604_48 part604_52) (combine part604_56 part604_60))))

end Levine.RankThreeLowCharts
