import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data02
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal30 (_ : Nat) (s : List Nat) := index30.lookupStars (RankThreeLowData.stars 30) s

theorem tags30 : row30.agrees = true := by kernel_check_true

private theorem part30_0 : Segment (row30.fastSlot terminal30) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part30_4 : Segment (row30.fastSlot terminal30) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part30_8 : Segment (row30.fastSlot terminal30) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part30_12 : Segment (row30.fastSlot terminal30) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part30_16 : Segment (row30.fastSlot terminal30) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part30_20 : Segment (row30.fastSlot terminal30) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part30_24 : Segment (row30.fastSlot terminal30) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part30_28 : Segment (row30.fastSlot terminal30) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part30_32 : Segment (row30.fastSlot terminal30) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part30_36 : Segment (row30.fastSlot terminal30) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part30_40 : Segment (row30.fastSlot terminal30) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part30_44 : Segment (row30.fastSlot terminal30) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part30_48 : Segment (row30.fastSlot terminal30) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part30_52 : Segment (row30.fastSlot terminal30) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part30_56 : Segment (row30.fastSlot terminal30) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part30_60 : Segment (row30.fastSlot terminal30) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay30 : row30.run terminal30 = true :=
  row30.run_of_fast_segment (by decide) terminal30 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part30_0 part30_4) (combine part30_8 part30_12)) (combine (combine part30_16 part30_20) (combine part30_24 part30_28))) (combine (combine (combine part30_32 part30_36) (combine part30_40 part30_44)) (combine (combine part30_48 part30_52) (combine part30_56 part30_60))))

end Levine.RankThreeLowCharts
