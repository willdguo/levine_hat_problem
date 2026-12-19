import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data18
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal309 (_ : Nat) (s : List Nat) := index309.lookupStars (RankThreeLowData.stars 309) s

theorem tags309 : row309.agrees = true := by kernel_check_true

private theorem part309_0 : Segment (row309.fastSlot terminal309) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part309_4 : Segment (row309.fastSlot terminal309) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part309_8 : Segment (row309.fastSlot terminal309) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part309_12 : Segment (row309.fastSlot terminal309) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part309_16 : Segment (row309.fastSlot terminal309) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part309_20 : Segment (row309.fastSlot terminal309) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part309_24 : Segment (row309.fastSlot terminal309) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part309_28 : Segment (row309.fastSlot terminal309) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part309_32 : Segment (row309.fastSlot terminal309) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part309_36 : Segment (row309.fastSlot terminal309) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part309_40 : Segment (row309.fastSlot terminal309) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part309_44 : Segment (row309.fastSlot terminal309) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part309_48 : Segment (row309.fastSlot terminal309) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part309_52 : Segment (row309.fastSlot terminal309) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part309_56 : Segment (row309.fastSlot terminal309) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part309_60 : Segment (row309.fastSlot terminal309) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay309 : row309.run terminal309 = true :=
  row309.run_of_fast_segment (by decide) terminal309 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part309_0 part309_4) (combine part309_8 part309_12)) (combine (combine part309_16 part309_20) (combine part309_24 part309_28))) (combine (combine (combine part309_32 part309_36) (combine part309_40 part309_44)) (combine (combine part309_48 part309_52) (combine part309_56 part309_60))))

end Levine.RankThreeLowCharts
