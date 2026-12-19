import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data01

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal22 (_ : Nat) (_ : List Nat) := false

theorem tags22 : row22.agrees = true := by kernel_check_true

private theorem part22_0 : Segment (row22.fastSlot terminal22) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part22_4 : Segment (row22.fastSlot terminal22) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part22_8 : Segment (row22.fastSlot terminal22) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part22_12 : Segment (row22.fastSlot terminal22) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part22_16 : Segment (row22.fastSlot terminal22) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part22_20 : Segment (row22.fastSlot terminal22) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part22_24 : Segment (row22.fastSlot terminal22) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part22_28 : Segment (row22.fastSlot terminal22) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part22_32 : Segment (row22.fastSlot terminal22) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part22_36 : Segment (row22.fastSlot terminal22) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part22_40 : Segment (row22.fastSlot terminal22) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part22_44 : Segment (row22.fastSlot terminal22) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part22_48 : Segment (row22.fastSlot terminal22) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part22_52 : Segment (row22.fastSlot terminal22) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part22_56 : Segment (row22.fastSlot terminal22) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part22_60 : Segment (row22.fastSlot terminal22) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay22 : row22.run terminal22 = true :=
  row22.run_of_fast_segment (by decide) terminal22 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part22_0 part22_4) (combine part22_8 part22_12)) (combine (combine part22_16 part22_20) (combine part22_24 part22_28))) (combine (combine (combine part22_32 part22_36) (combine part22_40 part22_44)) (combine (combine part22_48 part22_52) (combine part22_56 part22_60))))

end Levine.RankThreeLowCharts
