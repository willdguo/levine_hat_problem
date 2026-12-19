import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data12
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal200 (_ : Nat) (s : List Nat) := index200.lookupStars (RankThreeLowData.stars 200) s

theorem tags200 : row200.agrees = true := by kernel_check_true

private theorem part200_0 : Segment (row200.fastSlot terminal200) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part200_4 : Segment (row200.fastSlot terminal200) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part200_8 : Segment (row200.fastSlot terminal200) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part200_12 : Segment (row200.fastSlot terminal200) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part200_16 : Segment (row200.fastSlot terminal200) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part200_20 : Segment (row200.fastSlot terminal200) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part200_24 : Segment (row200.fastSlot terminal200) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part200_28 : Segment (row200.fastSlot terminal200) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part200_32 : Segment (row200.fastSlot terminal200) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part200_36 : Segment (row200.fastSlot terminal200) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part200_40 : Segment (row200.fastSlot terminal200) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part200_44 : Segment (row200.fastSlot terminal200) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part200_48 : Segment (row200.fastSlot terminal200) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part200_52 : Segment (row200.fastSlot terminal200) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part200_56 : Segment (row200.fastSlot terminal200) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part200_60 : Segment (row200.fastSlot terminal200) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay200 : row200.run terminal200 = true :=
  row200.run_of_fast_segment (by decide) terminal200 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part200_0 part200_4) (combine part200_8 part200_12)) (combine (combine part200_16 part200_20) (combine part200_24 part200_28))) (combine (combine (combine part200_32 part200_36) (combine part200_40 part200_44)) (combine (combine part200_48 part200_52) (combine part200_56 part200_60))))

end Levine.RankThreeLowCharts
