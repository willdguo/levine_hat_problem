import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data27

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal461 (_ : Nat) (_ : List Nat) := false

theorem tags461 : row461.agrees = true := by kernel_check_true

private theorem part461_0 : Segment (row461.fastSlot terminal461) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part461_4 : Segment (row461.fastSlot terminal461) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part461_8 : Segment (row461.fastSlot terminal461) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part461_12 : Segment (row461.fastSlot terminal461) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part461_16 : Segment (row461.fastSlot terminal461) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part461_20 : Segment (row461.fastSlot terminal461) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part461_24 : Segment (row461.fastSlot terminal461) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part461_28 : Segment (row461.fastSlot terminal461) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part461_32 : Segment (row461.fastSlot terminal461) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part461_36 : Segment (row461.fastSlot terminal461) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part461_40 : Segment (row461.fastSlot terminal461) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part461_44 : Segment (row461.fastSlot terminal461) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part461_48 : Segment (row461.fastSlot terminal461) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part461_52 : Segment (row461.fastSlot terminal461) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part461_56 : Segment (row461.fastSlot terminal461) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part461_60 : Segment (row461.fastSlot terminal461) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay461 : row461.run terminal461 = true :=
  row461.run_of_fast_segment (by decide) terminal461 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part461_0 part461_4) (combine part461_8 part461_12)) (combine (combine part461_16 part461_20) (combine part461_24 part461_28))) (combine (combine (combine part461_32 part461_36) (combine part461_40 part461_44)) (combine (combine part461_48 part461_52) (combine part461_56 part461_60))))

end Levine.RankThreeLowCharts
