import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data09

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal126 (_ : Nat) (_ : List Nat) := false

theorem tags126 : row126.agrees = true := by kernel_check_true

private theorem part126_0 : Segment (row126.fastSlot terminal126) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part126_4 : Segment (row126.fastSlot terminal126) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part126_8 : Segment (row126.fastSlot terminal126) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part126_12 : Segment (row126.fastSlot terminal126) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part126_16 : Segment (row126.fastSlot terminal126) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part126_20 : Segment (row126.fastSlot terminal126) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part126_24 : Segment (row126.fastSlot terminal126) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part126_28 : Segment (row126.fastSlot terminal126) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part126_32 : Segment (row126.fastSlot terminal126) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part126_36 : Segment (row126.fastSlot terminal126) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part126_40 : Segment (row126.fastSlot terminal126) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part126_44 : Segment (row126.fastSlot terminal126) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part126_48 : Segment (row126.fastSlot terminal126) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part126_52 : Segment (row126.fastSlot terminal126) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part126_56 : Segment (row126.fastSlot terminal126) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part126_60 : Segment (row126.fastSlot terminal126) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay126 : row126.run terminal126 = true :=
  row126.run_of_fast_segment (by decide) terminal126 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part126_0 part126_4) (combine part126_8 part126_12)) (combine (combine part126_16 part126_20) (combine part126_24 part126_28))) (combine (combine (combine part126_32 part126_36) (combine part126_40 part126_44)) (combine (combine part126_48 part126_52) (combine part126_56 part126_60))))

end Levine.RankThreeLowCharts
