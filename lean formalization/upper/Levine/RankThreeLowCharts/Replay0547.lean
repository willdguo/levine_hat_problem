import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data32

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal547 (_ : Nat) (_ : List Nat) := false

theorem tags547 : row547.agrees = true := by kernel_check_true

private theorem part547_0 : Segment (row547.fastSlot terminal547) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part547_4 : Segment (row547.fastSlot terminal547) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part547_8 : Segment (row547.fastSlot terminal547) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part547_12 : Segment (row547.fastSlot terminal547) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part547_16 : Segment (row547.fastSlot terminal547) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part547_20 : Segment (row547.fastSlot terminal547) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part547_24 : Segment (row547.fastSlot terminal547) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part547_28 : Segment (row547.fastSlot terminal547) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part547_32 : Segment (row547.fastSlot terminal547) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part547_36 : Segment (row547.fastSlot terminal547) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part547_40 : Segment (row547.fastSlot terminal547) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part547_44 : Segment (row547.fastSlot terminal547) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part547_48 : Segment (row547.fastSlot terminal547) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part547_52 : Segment (row547.fastSlot terminal547) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part547_56 : Segment (row547.fastSlot terminal547) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part547_60 : Segment (row547.fastSlot terminal547) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay547 : row547.run terminal547 = true :=
  row547.run_of_fast_segment (by decide) terminal547 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part547_0 part547_4) (combine part547_8 part547_12)) (combine (combine part547_16 part547_20) (combine part547_24 part547_28))) (combine (combine (combine part547_32 part547_36) (combine part547_40 part547_44)) (combine (combine part547_48 part547_52) (combine part547_56 part547_60))))

end Levine.RankThreeLowCharts
