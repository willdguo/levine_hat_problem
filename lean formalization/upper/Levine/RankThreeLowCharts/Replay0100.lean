import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data07
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal100 (_ : Nat) (s : List Nat) := index100.lookupStars (RankThreeLowData.stars 100) s

theorem tags100 : row100.agrees = true := by kernel_check_true

private theorem part100_0 : Segment (row100.fastSlot terminal100) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part100_4 : Segment (row100.fastSlot terminal100) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part100_8 : Segment (row100.fastSlot terminal100) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part100_12 : Segment (row100.fastSlot terminal100) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part100_16 : Segment (row100.fastSlot terminal100) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part100_20 : Segment (row100.fastSlot terminal100) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part100_24 : Segment (row100.fastSlot terminal100) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part100_28 : Segment (row100.fastSlot terminal100) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part100_32 : Segment (row100.fastSlot terminal100) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part100_36 : Segment (row100.fastSlot terminal100) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part100_40 : Segment (row100.fastSlot terminal100) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part100_44 : Segment (row100.fastSlot terminal100) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part100_48 : Segment (row100.fastSlot terminal100) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part100_52 : Segment (row100.fastSlot terminal100) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part100_56 : Segment (row100.fastSlot terminal100) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part100_60 : Segment (row100.fastSlot terminal100) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay100 : row100.run terminal100 = true :=
  row100.run_of_fast_segment (by decide) terminal100 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part100_0 part100_4) (combine part100_8 part100_12)) (combine (combine part100_16 part100_20) (combine part100_24 part100_28))) (combine (combine (combine part100_32 part100_36) (combine part100_40 part100_44)) (combine (combine part100_48 part100_52) (combine part100_56 part100_60))))

end Levine.RankThreeLowCharts
