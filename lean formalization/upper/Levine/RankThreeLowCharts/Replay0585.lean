import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data34

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal585 (_ : Nat) (_ : List Nat) := false

theorem tags585 : row585.agrees = true := by kernel_check_true

private theorem part585_0 : Segment (row585.fastSlot terminal585) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part585_4 : Segment (row585.fastSlot terminal585) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part585_8 : Segment (row585.fastSlot terminal585) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part585_12 : Segment (row585.fastSlot terminal585) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part585_16 : Segment (row585.fastSlot terminal585) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part585_20 : Segment (row585.fastSlot terminal585) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part585_24 : Segment (row585.fastSlot terminal585) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part585_28 : Segment (row585.fastSlot terminal585) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part585_32 : Segment (row585.fastSlot terminal585) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part585_36 : Segment (row585.fastSlot terminal585) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part585_40 : Segment (row585.fastSlot terminal585) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part585_44 : Segment (row585.fastSlot terminal585) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part585_48 : Segment (row585.fastSlot terminal585) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part585_52 : Segment (row585.fastSlot terminal585) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part585_56 : Segment (row585.fastSlot terminal585) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part585_60 : Segment (row585.fastSlot terminal585) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay585 : row585.run terminal585 = true :=
  row585.run_of_fast_segment (by decide) terminal585 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part585_0 part585_4) (combine part585_8 part585_12)) (combine (combine part585_16 part585_20) (combine part585_24 part585_28))) (combine (combine (combine part585_32 part585_36) (combine part585_40 part585_44)) (combine (combine part585_48 part585_52) (combine part585_56 part585_60))))

end Levine.RankThreeLowCharts
