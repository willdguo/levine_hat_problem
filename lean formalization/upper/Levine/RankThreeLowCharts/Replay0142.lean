import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data10

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal142 (_ : Nat) (_ : List Nat) := false

theorem tags142 : row142.agrees = true := by kernel_check_true

private theorem part142_0 : Segment (row142.fastSlot terminal142) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part142_4 : Segment (row142.fastSlot terminal142) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part142_8 : Segment (row142.fastSlot terminal142) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part142_12 : Segment (row142.fastSlot terminal142) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part142_16 : Segment (row142.fastSlot terminal142) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part142_20 : Segment (row142.fastSlot terminal142) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part142_24 : Segment (row142.fastSlot terminal142) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part142_28 : Segment (row142.fastSlot terminal142) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part142_32 : Segment (row142.fastSlot terminal142) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part142_36 : Segment (row142.fastSlot terminal142) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part142_40 : Segment (row142.fastSlot terminal142) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part142_44 : Segment (row142.fastSlot terminal142) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part142_48 : Segment (row142.fastSlot terminal142) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part142_52 : Segment (row142.fastSlot terminal142) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part142_56 : Segment (row142.fastSlot terminal142) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part142_60 : Segment (row142.fastSlot terminal142) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay142 : row142.run terminal142 = true :=
  row142.run_of_fast_segment (by decide) terminal142 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part142_0 part142_4) (combine part142_8 part142_12)) (combine (combine part142_16 part142_20) (combine part142_24 part142_28))) (combine (combine (combine part142_32 part142_36) (combine part142_40 part142_44)) (combine (combine part142_48 part142_52) (combine part142_56 part142_60))))

end Levine.RankThreeLowCharts
