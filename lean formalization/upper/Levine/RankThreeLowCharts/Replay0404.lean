import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data24

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal404 (_ : Nat) (_ : List Nat) := false

theorem tags404 : row404.agrees = true := by kernel_check_true

private theorem part404_0 : Segment (row404.fastSlot terminal404) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part404_4 : Segment (row404.fastSlot terminal404) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part404_8 : Segment (row404.fastSlot terminal404) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part404_12 : Segment (row404.fastSlot terminal404) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part404_16 : Segment (row404.fastSlot terminal404) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part404_20 : Segment (row404.fastSlot terminal404) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part404_24 : Segment (row404.fastSlot terminal404) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part404_28 : Segment (row404.fastSlot terminal404) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part404_32 : Segment (row404.fastSlot terminal404) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part404_36 : Segment (row404.fastSlot terminal404) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part404_40 : Segment (row404.fastSlot terminal404) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part404_44 : Segment (row404.fastSlot terminal404) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part404_48 : Segment (row404.fastSlot terminal404) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part404_52 : Segment (row404.fastSlot terminal404) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part404_56 : Segment (row404.fastSlot terminal404) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part404_60 : Segment (row404.fastSlot terminal404) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay404 : row404.run terminal404 = true :=
  row404.run_of_fast_segment (by decide) terminal404 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part404_0 part404_4) (combine part404_8 part404_12)) (combine (combine part404_16 part404_20) (combine part404_24 part404_28))) (combine (combine (combine part404_32 part404_36) (combine part404_40 part404_44)) (combine (combine part404_48 part404_52) (combine part404_56 part404_60))))

end Levine.RankThreeLowCharts
