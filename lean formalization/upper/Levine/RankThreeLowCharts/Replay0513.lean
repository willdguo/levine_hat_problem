import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data30
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal513 (_ : Nat) (s : List Nat) := index513.lookupStars (RankThreeLowData.stars 513) s

theorem tags513 : row513.agrees = true := by kernel_check_true

private theorem part513_0 : Segment (row513.fastSlot terminal513) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part513_4 : Segment (row513.fastSlot terminal513) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part513_8 : Segment (row513.fastSlot terminal513) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part513_12 : Segment (row513.fastSlot terminal513) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part513_16 : Segment (row513.fastSlot terminal513) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part513_20 : Segment (row513.fastSlot terminal513) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part513_24 : Segment (row513.fastSlot terminal513) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part513_28 : Segment (row513.fastSlot terminal513) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part513_32 : Segment (row513.fastSlot terminal513) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part513_36 : Segment (row513.fastSlot terminal513) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part513_40 : Segment (row513.fastSlot terminal513) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part513_44 : Segment (row513.fastSlot terminal513) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part513_48 : Segment (row513.fastSlot terminal513) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part513_52 : Segment (row513.fastSlot terminal513) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part513_56 : Segment (row513.fastSlot terminal513) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part513_60 : Segment (row513.fastSlot terminal513) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay513 : row513.run terminal513 = true :=
  row513.run_of_fast_segment (by decide) terminal513 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part513_0 part513_4) (combine part513_8 part513_12)) (combine (combine part513_16 part513_20) (combine part513_24 part513_28))) (combine (combine (combine part513_32 part513_36) (combine part513_40 part513_44)) (combine (combine part513_48 part513_52) (combine part513_56 part513_60))))

end Levine.RankThreeLowCharts
