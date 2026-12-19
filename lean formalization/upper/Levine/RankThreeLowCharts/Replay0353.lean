import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data20

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal353 (_ : Nat) (_ : List Nat) := false

theorem tags353 : row353.agrees = true := by kernel_check_true

private theorem part353_0 : Segment (row353.fastSlot terminal353) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part353_4 : Segment (row353.fastSlot terminal353) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part353_8 : Segment (row353.fastSlot terminal353) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part353_12 : Segment (row353.fastSlot terminal353) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part353_16 : Segment (row353.fastSlot terminal353) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part353_20 : Segment (row353.fastSlot terminal353) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part353_24 : Segment (row353.fastSlot terminal353) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part353_28 : Segment (row353.fastSlot terminal353) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part353_32 : Segment (row353.fastSlot terminal353) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part353_36 : Segment (row353.fastSlot terminal353) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part353_40 : Segment (row353.fastSlot terminal353) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part353_44 : Segment (row353.fastSlot terminal353) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part353_48 : Segment (row353.fastSlot terminal353) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part353_52 : Segment (row353.fastSlot terminal353) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part353_56 : Segment (row353.fastSlot terminal353) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part353_60 : Segment (row353.fastSlot terminal353) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay353 : row353.run terminal353 = true :=
  row353.run_of_fast_segment (by decide) terminal353 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part353_0 part353_4) (combine part353_8 part353_12)) (combine (combine part353_16 part353_20) (combine part353_24 part353_28))) (combine (combine (combine part353_32 part353_36) (combine part353_40 part353_44)) (combine (combine part353_48 part353_52) (combine part353_56 part353_60))))

end Levine.RankThreeLowCharts
