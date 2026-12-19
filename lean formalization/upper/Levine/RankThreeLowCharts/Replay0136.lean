import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data09
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal136 (_ : Nat) (s : List Nat) := index136.lookupStars (RankThreeLowData.stars 136) s

theorem tags136 : row136.agrees = true := by kernel_check_true

private theorem part136_0 : Segment (row136.fastSlot terminal136) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part136_4 : Segment (row136.fastSlot terminal136) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part136_8 : Segment (row136.fastSlot terminal136) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part136_12 : Segment (row136.fastSlot terminal136) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part136_16 : Segment (row136.fastSlot terminal136) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part136_20 : Segment (row136.fastSlot terminal136) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part136_24 : Segment (row136.fastSlot terminal136) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part136_28 : Segment (row136.fastSlot terminal136) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part136_32 : Segment (row136.fastSlot terminal136) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part136_36 : Segment (row136.fastSlot terminal136) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part136_40 : Segment (row136.fastSlot terminal136) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part136_44 : Segment (row136.fastSlot terminal136) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part136_48 : Segment (row136.fastSlot terminal136) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part136_52 : Segment (row136.fastSlot terminal136) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part136_56 : Segment (row136.fastSlot terminal136) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part136_60 : Segment (row136.fastSlot terminal136) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay136 : row136.run terminal136 = true :=
  row136.run_of_fast_segment (by decide) terminal136 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part136_0 part136_4) (combine part136_8 part136_12)) (combine (combine part136_16 part136_20) (combine part136_24 part136_28))) (combine (combine (combine part136_32 part136_36) (combine part136_40 part136_44)) (combine (combine part136_48 part136_52) (combine part136_56 part136_60))))

end Levine.RankThreeLowCharts
