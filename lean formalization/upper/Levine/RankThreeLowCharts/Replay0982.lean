import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data44
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal982 (_ : Nat) (s : List Nat) := index982.lookupStars (RankThreeLowData.stars 982) s

theorem tags982 : row982.agrees = true := by kernel_check_true

private theorem part982_0 : Segment (row982.fastSlot terminal982) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part982_4 : Segment (row982.fastSlot terminal982) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part982_8 : Segment (row982.fastSlot terminal982) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part982_12 : Segment (row982.fastSlot terminal982) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part982_16 : Segment (row982.fastSlot terminal982) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part982_20 : Segment (row982.fastSlot terminal982) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part982_24 : Segment (row982.fastSlot terminal982) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part982_28 : Segment (row982.fastSlot terminal982) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part982_32 : Segment (row982.fastSlot terminal982) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part982_36 : Segment (row982.fastSlot terminal982) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part982_40 : Segment (row982.fastSlot terminal982) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part982_44 : Segment (row982.fastSlot terminal982) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part982_48 : Segment (row982.fastSlot terminal982) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part982_52 : Segment (row982.fastSlot terminal982) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part982_56 : Segment (row982.fastSlot terminal982) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part982_60 : Segment (row982.fastSlot terminal982) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay982 : row982.run terminal982 = true :=
  row982.run_of_fast_segment (by decide) terminal982 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part982_0 part982_4) (combine part982_8 part982_12)) (combine (combine part982_16 part982_20) (combine part982_24 part982_28))) (combine (combine (combine part982_32 part982_36) (combine part982_40 part982_44)) (combine (combine part982_48 part982_52) (combine part982_56 part982_60))))

end Levine.RankThreeLowCharts
