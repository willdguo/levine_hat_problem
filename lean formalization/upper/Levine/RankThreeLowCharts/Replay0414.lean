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

def terminal414 (_ : Nat) (s : List Nat) := index414.lookupStars (RankThreeLowData.stars 414) s

theorem tags414 : row414.agrees = true := by kernel_check_true

private theorem part414_0 : Segment (row414.fastSlot terminal414) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part414_4 : Segment (row414.fastSlot terminal414) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part414_8 : Segment (row414.fastSlot terminal414) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part414_12 : Segment (row414.fastSlot terminal414) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part414_16 : Segment (row414.fastSlot terminal414) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part414_20 : Segment (row414.fastSlot terminal414) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part414_24 : Segment (row414.fastSlot terminal414) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part414_28 : Segment (row414.fastSlot terminal414) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part414_32 : Segment (row414.fastSlot terminal414) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part414_36 : Segment (row414.fastSlot terminal414) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part414_40 : Segment (row414.fastSlot terminal414) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part414_44 : Segment (row414.fastSlot terminal414) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part414_48 : Segment (row414.fastSlot terminal414) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part414_52 : Segment (row414.fastSlot terminal414) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part414_56 : Segment (row414.fastSlot terminal414) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part414_60 : Segment (row414.fastSlot terminal414) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay414 : row414.run terminal414 = true :=
  row414.run_of_fast_segment (by decide) terminal414 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part414_0 part414_4) (combine part414_8 part414_12)) (combine (combine part414_16 part414_20) (combine part414_24 part414_28))) (combine (combine (combine part414_32 part414_36) (combine part414_40 part414_44)) (combine (combine part414_48 part414_52) (combine part414_56 part414_60))))

end Levine.RankThreeLowCharts
