import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data22
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal373 (_ : Nat) (s : List Nat) := index373.lookupStars (RankThreeLowData.stars 373) s

theorem tags373 : row373.agrees = true := by kernel_check_true

private theorem part373_0 : Segment (row373.fastSlot terminal373) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part373_4 : Segment (row373.fastSlot terminal373) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part373_8 : Segment (row373.fastSlot terminal373) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part373_12 : Segment (row373.fastSlot terminal373) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part373_16 : Segment (row373.fastSlot terminal373) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part373_20 : Segment (row373.fastSlot terminal373) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part373_24 : Segment (row373.fastSlot terminal373) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part373_28 : Segment (row373.fastSlot terminal373) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part373_32 : Segment (row373.fastSlot terminal373) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part373_36 : Segment (row373.fastSlot terminal373) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part373_40 : Segment (row373.fastSlot terminal373) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part373_44 : Segment (row373.fastSlot terminal373) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part373_48 : Segment (row373.fastSlot terminal373) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part373_52 : Segment (row373.fastSlot terminal373) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part373_56 : Segment (row373.fastSlot terminal373) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part373_60 : Segment (row373.fastSlot terminal373) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay373 : row373.run terminal373 = true :=
  row373.run_of_fast_segment (by decide) terminal373 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part373_0 part373_4) (combine part373_8 part373_12)) (combine (combine part373_16 part373_20) (combine part373_24 part373_28))) (combine (combine (combine part373_32 part373_36) (combine part373_40 part373_44)) (combine (combine part373_48 part373_52) (combine part373_56 part373_60))))

end Levine.RankThreeLowCharts
