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

def terminal974 (_ : Nat) (s : List Nat) := index974.lookupStars (RankThreeLowData.stars 974) s

theorem tags974 : row974.agrees = true := by kernel_check_true

private theorem part974_0 : Segment (row974.fastSlot terminal974) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part974_4 : Segment (row974.fastSlot terminal974) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part974_8 : Segment (row974.fastSlot terminal974) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part974_12 : Segment (row974.fastSlot terminal974) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part974_16 : Segment (row974.fastSlot terminal974) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part974_20 : Segment (row974.fastSlot terminal974) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part974_24 : Segment (row974.fastSlot terminal974) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part974_28 : Segment (row974.fastSlot terminal974) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part974_32 : Segment (row974.fastSlot terminal974) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part974_36 : Segment (row974.fastSlot terminal974) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part974_40 : Segment (row974.fastSlot terminal974) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part974_44 : Segment (row974.fastSlot terminal974) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part974_48 : Segment (row974.fastSlot terminal974) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part974_52 : Segment (row974.fastSlot terminal974) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part974_56 : Segment (row974.fastSlot terminal974) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part974_60 : Segment (row974.fastSlot terminal974) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay974 : row974.run terminal974 = true :=
  row974.run_of_fast_segment (by decide) terminal974 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part974_0 part974_4) (combine part974_8 part974_12)) (combine (combine part974_16 part974_20) (combine part974_24 part974_28))) (combine (combine (combine part974_32 part974_36) (combine part974_40 part974_44)) (combine (combine part974_48 part974_52) (combine part974_56 part974_60))))

end Levine.RankThreeLowCharts
