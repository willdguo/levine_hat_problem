import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data35

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal607 (_ : Nat) (_ : List Nat) := false

theorem tags607 : row607.agrees = true := by kernel_check_true

private theorem part607_0 : Segment (row607.fastSlot terminal607) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part607_4 : Segment (row607.fastSlot terminal607) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part607_8 : Segment (row607.fastSlot terminal607) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part607_12 : Segment (row607.fastSlot terminal607) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part607_16 : Segment (row607.fastSlot terminal607) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part607_20 : Segment (row607.fastSlot terminal607) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part607_24 : Segment (row607.fastSlot terminal607) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part607_28 : Segment (row607.fastSlot terminal607) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part607_32 : Segment (row607.fastSlot terminal607) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part607_36 : Segment (row607.fastSlot terminal607) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part607_40 : Segment (row607.fastSlot terminal607) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part607_44 : Segment (row607.fastSlot terminal607) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part607_48 : Segment (row607.fastSlot terminal607) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part607_52 : Segment (row607.fastSlot terminal607) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part607_56 : Segment (row607.fastSlot terminal607) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part607_60 : Segment (row607.fastSlot terminal607) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay607 : row607.run terminal607 = true :=
  row607.run_of_fast_segment (by decide) terminal607 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part607_0 part607_4) (combine part607_8 part607_12)) (combine (combine part607_16 part607_20) (combine part607_24 part607_28))) (combine (combine (combine part607_32 part607_36) (combine part607_40 part607_44)) (combine (combine part607_48 part607_52) (combine part607_56 part607_60))))

end Levine.RankThreeLowCharts
