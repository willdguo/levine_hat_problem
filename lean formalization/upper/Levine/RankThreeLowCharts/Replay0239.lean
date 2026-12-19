import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data13
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal239 (_ : Nat) (s : List Nat) := index239.lookupStars (RankThreeLowData.stars 239) s

theorem tags239 : row239.agrees = true := by kernel_check_true

private theorem part239_0 : Segment (row239.fastSlot terminal239) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part239_4 : Segment (row239.fastSlot terminal239) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part239_8 : Segment (row239.fastSlot terminal239) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part239_12 : Segment (row239.fastSlot terminal239) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part239_16 : Segment (row239.fastSlot terminal239) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part239_20 : Segment (row239.fastSlot terminal239) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part239_24 : Segment (row239.fastSlot terminal239) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part239_28 : Segment (row239.fastSlot terminal239) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part239_32 : Segment (row239.fastSlot terminal239) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part239_36 : Segment (row239.fastSlot terminal239) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part239_40 : Segment (row239.fastSlot terminal239) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part239_44 : Segment (row239.fastSlot terminal239) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part239_48 : Segment (row239.fastSlot terminal239) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part239_52 : Segment (row239.fastSlot terminal239) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part239_56 : Segment (row239.fastSlot terminal239) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part239_60 : Segment (row239.fastSlot terminal239) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay239 : row239.run terminal239 = true :=
  row239.run_of_fast_segment (by decide) terminal239 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part239_0 part239_4) (combine part239_8 part239_12)) (combine (combine part239_16 part239_20) (combine part239_24 part239_28))) (combine (combine (combine part239_32 part239_36) (combine part239_40 part239_44)) (combine (combine part239_48 part239_52) (combine part239_56 part239_60))))

end Levine.RankThreeLowCharts
