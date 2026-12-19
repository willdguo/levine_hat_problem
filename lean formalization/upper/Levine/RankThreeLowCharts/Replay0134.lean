import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data09

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal134 (_ : Nat) (_ : List Nat) := false

theorem tags134 : row134.agrees = true := by kernel_check_true

private theorem part134_0 : Segment (row134.fastSlot terminal134) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part134_4 : Segment (row134.fastSlot terminal134) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part134_8 : Segment (row134.fastSlot terminal134) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part134_12 : Segment (row134.fastSlot terminal134) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part134_16 : Segment (row134.fastSlot terminal134) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part134_20 : Segment (row134.fastSlot terminal134) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part134_24 : Segment (row134.fastSlot terminal134) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part134_28 : Segment (row134.fastSlot terminal134) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part134_32 : Segment (row134.fastSlot terminal134) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part134_36 : Segment (row134.fastSlot terminal134) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part134_40 : Segment (row134.fastSlot terminal134) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part134_44 : Segment (row134.fastSlot terminal134) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part134_48 : Segment (row134.fastSlot terminal134) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part134_52 : Segment (row134.fastSlot terminal134) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part134_56 : Segment (row134.fastSlot terminal134) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part134_60 : Segment (row134.fastSlot terminal134) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay134 : row134.run terminal134 = true :=
  row134.run_of_fast_segment (by decide) terminal134 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part134_0 part134_4) (combine part134_8 part134_12)) (combine (combine part134_16 part134_20) (combine part134_24 part134_28))) (combine (combine (combine part134_32 part134_36) (combine part134_40 part134_44)) (combine (combine part134_48 part134_52) (combine part134_56 part134_60))))

end Levine.RankThreeLowCharts
