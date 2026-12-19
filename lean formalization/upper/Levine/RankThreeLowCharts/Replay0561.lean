import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data32
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal561 (_ : Nat) (s : List Nat) := index561.lookupStars (RankThreeLowData.stars 561) s

theorem tags561 : row561.agrees = true := by kernel_check_true

private theorem part561_0 : Segment (row561.fastSlot terminal561) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part561_4 : Segment (row561.fastSlot terminal561) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part561_8 : Segment (row561.fastSlot terminal561) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part561_12 : Segment (row561.fastSlot terminal561) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part561_16 : Segment (row561.fastSlot terminal561) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part561_20 : Segment (row561.fastSlot terminal561) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part561_24 : Segment (row561.fastSlot terminal561) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part561_28 : Segment (row561.fastSlot terminal561) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part561_32 : Segment (row561.fastSlot terminal561) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part561_36 : Segment (row561.fastSlot terminal561) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part561_40 : Segment (row561.fastSlot terminal561) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part561_44 : Segment (row561.fastSlot terminal561) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part561_48 : Segment (row561.fastSlot terminal561) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part561_52 : Segment (row561.fastSlot terminal561) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part561_56 : Segment (row561.fastSlot terminal561) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part561_60 : Segment (row561.fastSlot terminal561) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay561 : row561.run terminal561 = true :=
  row561.run_of_fast_segment (by decide) terminal561 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part561_0 part561_4) (combine part561_8 part561_12)) (combine (combine part561_16 part561_20) (combine part561_24 part561_28))) (combine (combine (combine part561_32 part561_36) (combine part561_40 part561_44)) (combine (combine part561_48 part561_52) (combine part561_56 part561_60))))

end Levine.RankThreeLowCharts
