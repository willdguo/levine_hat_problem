import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data15
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal266 (_ : Nat) (s : List Nat) := index266.lookupStars (RankThreeLowData.stars 266) s

theorem tags266 : row266.agrees = true := by kernel_check_true

private theorem part266_0 : Segment (row266.fastSlot terminal266) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part266_4 : Segment (row266.fastSlot terminal266) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part266_8 : Segment (row266.fastSlot terminal266) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part266_12 : Segment (row266.fastSlot terminal266) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part266_16 : Segment (row266.fastSlot terminal266) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part266_20 : Segment (row266.fastSlot terminal266) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part266_24 : Segment (row266.fastSlot terminal266) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part266_28 : Segment (row266.fastSlot terminal266) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part266_32 : Segment (row266.fastSlot terminal266) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part266_36 : Segment (row266.fastSlot terminal266) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part266_40 : Segment (row266.fastSlot terminal266) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part266_44 : Segment (row266.fastSlot terminal266) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part266_48 : Segment (row266.fastSlot terminal266) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part266_52 : Segment (row266.fastSlot terminal266) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part266_56 : Segment (row266.fastSlot terminal266) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part266_60 : Segment (row266.fastSlot terminal266) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay266 : row266.run terminal266 = true :=
  row266.run_of_fast_segment (by decide) terminal266 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part266_0 part266_4) (combine part266_8 part266_12)) (combine (combine part266_16 part266_20) (combine part266_24 part266_28))) (combine (combine (combine part266_32 part266_36) (combine part266_40 part266_44)) (combine (combine part266_48 part266_52) (combine part266_56 part266_60))))

end Levine.RankThreeLowCharts
