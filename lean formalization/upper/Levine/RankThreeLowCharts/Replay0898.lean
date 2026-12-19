import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data43
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal898 (_ : Nat) (s : List Nat) := index898.lookupStars (RankThreeLowData.stars 898) s

theorem tags898 : row898.agrees = true := by kernel_check_true

private theorem part898_0 : Segment (row898.fastSlot terminal898) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part898_4 : Segment (row898.fastSlot terminal898) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part898_8 : Segment (row898.fastSlot terminal898) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part898_12 : Segment (row898.fastSlot terminal898) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part898_16 : Segment (row898.fastSlot terminal898) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part898_20 : Segment (row898.fastSlot terminal898) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part898_24 : Segment (row898.fastSlot terminal898) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part898_28 : Segment (row898.fastSlot terminal898) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part898_32 : Segment (row898.fastSlot terminal898) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part898_36 : Segment (row898.fastSlot terminal898) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part898_40 : Segment (row898.fastSlot terminal898) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part898_44 : Segment (row898.fastSlot terminal898) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part898_48 : Segment (row898.fastSlot terminal898) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part898_52 : Segment (row898.fastSlot terminal898) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part898_56 : Segment (row898.fastSlot terminal898) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part898_60 : Segment (row898.fastSlot terminal898) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay898 : row898.run terminal898 = true :=
  row898.run_of_fast_segment (by decide) terminal898 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part898_0 part898_4) (combine part898_8 part898_12)) (combine (combine part898_16 part898_20) (combine part898_24 part898_28))) (combine (combine (combine part898_32 part898_36) (combine part898_40 part898_44)) (combine (combine part898_48 part898_52) (combine part898_56 part898_60))))

end Levine.RankThreeLowCharts
