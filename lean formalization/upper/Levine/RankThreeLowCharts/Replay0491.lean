import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data29

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal491 (_ : Nat) (_ : List Nat) := false

theorem tags491 : row491.agrees = true := by kernel_check_true

private theorem part491_0 : Segment (row491.fastSlot terminal491) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part491_4 : Segment (row491.fastSlot terminal491) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part491_8 : Segment (row491.fastSlot terminal491) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part491_12 : Segment (row491.fastSlot terminal491) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part491_16 : Segment (row491.fastSlot terminal491) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part491_20 : Segment (row491.fastSlot terminal491) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part491_24 : Segment (row491.fastSlot terminal491) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part491_28 : Segment (row491.fastSlot terminal491) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part491_32 : Segment (row491.fastSlot terminal491) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part491_36 : Segment (row491.fastSlot terminal491) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part491_40 : Segment (row491.fastSlot terminal491) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part491_44 : Segment (row491.fastSlot terminal491) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part491_48 : Segment (row491.fastSlot terminal491) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part491_52 : Segment (row491.fastSlot terminal491) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part491_56 : Segment (row491.fastSlot terminal491) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part491_60 : Segment (row491.fastSlot terminal491) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay491 : row491.run terminal491 = true :=
  row491.run_of_fast_segment (by decide) terminal491 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part491_0 part491_4) (combine part491_8 part491_12)) (combine (combine part491_16 part491_20) (combine part491_24 part491_28))) (combine (combine (combine part491_32 part491_36) (combine part491_40 part491_44)) (combine (combine part491_48 part491_52) (combine part491_56 part491_60))))

end Levine.RankThreeLowCharts
