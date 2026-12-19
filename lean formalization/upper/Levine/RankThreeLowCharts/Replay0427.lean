import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data25

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal427 (_ : Nat) (_ : List Nat) := false

theorem tags427 : row427.agrees = true := by kernel_check_true

private theorem part427_0 : Segment (row427.fastSlot terminal427) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part427_4 : Segment (row427.fastSlot terminal427) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part427_8 : Segment (row427.fastSlot terminal427) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part427_12 : Segment (row427.fastSlot terminal427) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part427_16 : Segment (row427.fastSlot terminal427) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part427_20 : Segment (row427.fastSlot terminal427) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part427_24 : Segment (row427.fastSlot terminal427) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part427_28 : Segment (row427.fastSlot terminal427) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part427_32 : Segment (row427.fastSlot terminal427) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part427_36 : Segment (row427.fastSlot terminal427) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part427_40 : Segment (row427.fastSlot terminal427) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part427_44 : Segment (row427.fastSlot terminal427) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part427_48 : Segment (row427.fastSlot terminal427) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part427_52 : Segment (row427.fastSlot terminal427) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part427_56 : Segment (row427.fastSlot terminal427) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part427_60 : Segment (row427.fastSlot terminal427) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay427 : row427.run terminal427 = true :=
  row427.run_of_fast_segment (by decide) terminal427 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part427_0 part427_4) (combine part427_8 part427_12)) (combine (combine part427_16 part427_20) (combine part427_24 part427_28))) (combine (combine (combine part427_32 part427_36) (combine part427_40 part427_44)) (combine (combine part427_48 part427_52) (combine part427_56 part427_60))))

end Levine.RankThreeLowCharts
