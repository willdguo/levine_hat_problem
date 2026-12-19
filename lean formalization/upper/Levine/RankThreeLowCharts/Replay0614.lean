import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data35

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal614 (_ : Nat) (_ : List Nat) := false

theorem tags614 : row614.agrees = true := by kernel_check_true

private theorem part614_0 : Segment (row614.fastSlot terminal614) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part614_4 : Segment (row614.fastSlot terminal614) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part614_8 : Segment (row614.fastSlot terminal614) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part614_12 : Segment (row614.fastSlot terminal614) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part614_16 : Segment (row614.fastSlot terminal614) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part614_20 : Segment (row614.fastSlot terminal614) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part614_24 : Segment (row614.fastSlot terminal614) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part614_28 : Segment (row614.fastSlot terminal614) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part614_32 : Segment (row614.fastSlot terminal614) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part614_36 : Segment (row614.fastSlot terminal614) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part614_40 : Segment (row614.fastSlot terminal614) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part614_44 : Segment (row614.fastSlot terminal614) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part614_48 : Segment (row614.fastSlot terminal614) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part614_52 : Segment (row614.fastSlot terminal614) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part614_56 : Segment (row614.fastSlot terminal614) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part614_60 : Segment (row614.fastSlot terminal614) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay614 : row614.run terminal614 = true :=
  row614.run_of_fast_segment (by decide) terminal614 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part614_0 part614_4) (combine part614_8 part614_12)) (combine (combine part614_16 part614_20) (combine part614_24 part614_28))) (combine (combine (combine part614_32 part614_36) (combine part614_40 part614_44)) (combine (combine part614_48 part614_52) (combine part614_56 part614_60))))

end Levine.RankThreeLowCharts
