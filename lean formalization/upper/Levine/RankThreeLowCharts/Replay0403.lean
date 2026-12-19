import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data24
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal403 (_ : Nat) (s : List Nat) := index403.lookupStars (RankThreeLowData.stars 403) s

theorem tags403 : row403.agrees = true := by kernel_check_true

private theorem part403_0 : Segment (row403.fastSlot terminal403) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part403_4 : Segment (row403.fastSlot terminal403) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part403_8 : Segment (row403.fastSlot terminal403) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part403_12 : Segment (row403.fastSlot terminal403) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part403_16 : Segment (row403.fastSlot terminal403) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part403_20 : Segment (row403.fastSlot terminal403) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part403_24 : Segment (row403.fastSlot terminal403) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part403_28 : Segment (row403.fastSlot terminal403) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part403_32 : Segment (row403.fastSlot terminal403) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part403_36 : Segment (row403.fastSlot terminal403) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part403_40 : Segment (row403.fastSlot terminal403) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part403_44 : Segment (row403.fastSlot terminal403) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part403_48 : Segment (row403.fastSlot terminal403) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part403_52 : Segment (row403.fastSlot terminal403) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part403_56 : Segment (row403.fastSlot terminal403) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part403_60 : Segment (row403.fastSlot terminal403) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay403 : row403.run terminal403 = true :=
  row403.run_of_fast_segment (by decide) terminal403 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part403_0 part403_4) (combine part403_8 part403_12)) (combine (combine part403_16 part403_20) (combine part403_24 part403_28))) (combine (combine (combine part403_32 part403_36) (combine part403_40 part403_44)) (combine (combine part403_48 part403_52) (combine part403_56 part403_60))))

end Levine.RankThreeLowCharts
