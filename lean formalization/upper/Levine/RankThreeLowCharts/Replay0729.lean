import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data38
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal729 (_ : Nat) (s : List Nat) := index729.lookupStars (RankThreeLowData.stars 729) s

theorem tags729 : row729.agrees = true := by kernel_check_true

private theorem part729_0 : Segment (row729.fastSlot terminal729) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part729_4 : Segment (row729.fastSlot terminal729) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part729_8 : Segment (row729.fastSlot terminal729) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part729_12 : Segment (row729.fastSlot terminal729) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part729_16 : Segment (row729.fastSlot terminal729) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part729_20 : Segment (row729.fastSlot terminal729) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part729_24 : Segment (row729.fastSlot terminal729) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part729_28 : Segment (row729.fastSlot terminal729) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part729_32 : Segment (row729.fastSlot terminal729) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part729_36 : Segment (row729.fastSlot terminal729) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part729_40 : Segment (row729.fastSlot terminal729) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part729_44 : Segment (row729.fastSlot terminal729) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part729_48 : Segment (row729.fastSlot terminal729) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part729_52 : Segment (row729.fastSlot terminal729) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part729_56 : Segment (row729.fastSlot terminal729) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part729_60 : Segment (row729.fastSlot terminal729) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay729 : row729.run terminal729 = true :=
  row729.run_of_fast_segment (by decide) terminal729 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part729_0 part729_4) (combine part729_8 part729_12)) (combine (combine part729_16 part729_20) (combine part729_24 part729_28))) (combine (combine (combine part729_32 part729_36) (combine part729_40 part729_44)) (combine (combine part729_48 part729_52) (combine part729_56 part729_60))))

end Levine.RankThreeLowCharts
