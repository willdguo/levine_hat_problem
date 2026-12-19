import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data43
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal972 (_ : Nat) (s : List Nat) := index972.lookupStars (RankThreeLowData.stars 972) s

theorem tags972 : row972.agrees = true := by kernel_check_true

private theorem part972_0 : Segment (row972.fastSlot terminal972) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part972_4 : Segment (row972.fastSlot terminal972) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part972_8 : Segment (row972.fastSlot terminal972) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part972_12 : Segment (row972.fastSlot terminal972) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part972_16 : Segment (row972.fastSlot terminal972) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part972_20 : Segment (row972.fastSlot terminal972) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part972_24 : Segment (row972.fastSlot terminal972) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part972_28 : Segment (row972.fastSlot terminal972) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part972_32 : Segment (row972.fastSlot terminal972) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part972_36 : Segment (row972.fastSlot terminal972) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part972_40 : Segment (row972.fastSlot terminal972) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part972_44 : Segment (row972.fastSlot terminal972) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part972_48 : Segment (row972.fastSlot terminal972) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part972_52 : Segment (row972.fastSlot terminal972) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part972_56 : Segment (row972.fastSlot terminal972) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part972_60 : Segment (row972.fastSlot terminal972) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay972 : row972.run terminal972 = true :=
  row972.run_of_fast_segment (by decide) terminal972 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part972_0 part972_4) (combine part972_8 part972_12)) (combine (combine part972_16 part972_20) (combine part972_24 part972_28))) (combine (combine (combine part972_32 part972_36) (combine part972_40 part972_44)) (combine (combine part972_48 part972_52) (combine part972_56 part972_60))))

end Levine.RankThreeLowCharts
