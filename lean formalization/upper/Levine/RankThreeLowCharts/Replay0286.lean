import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data16
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal286 (_ : Nat) (s : List Nat) := index286.lookupStars (RankThreeLowData.stars 286) s

theorem tags286 : row286.agrees = true := by kernel_check_true

private theorem part286_0 : Segment (row286.fastSlot terminal286) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part286_4 : Segment (row286.fastSlot terminal286) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part286_8 : Segment (row286.fastSlot terminal286) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part286_12 : Segment (row286.fastSlot terminal286) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part286_16 : Segment (row286.fastSlot terminal286) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part286_20 : Segment (row286.fastSlot terminal286) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part286_24 : Segment (row286.fastSlot terminal286) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part286_28 : Segment (row286.fastSlot terminal286) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part286_32 : Segment (row286.fastSlot terminal286) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part286_36 : Segment (row286.fastSlot terminal286) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part286_40 : Segment (row286.fastSlot terminal286) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part286_44 : Segment (row286.fastSlot terminal286) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part286_48 : Segment (row286.fastSlot terminal286) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part286_52 : Segment (row286.fastSlot terminal286) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part286_56 : Segment (row286.fastSlot terminal286) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part286_60 : Segment (row286.fastSlot terminal286) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay286 : row286.run terminal286 = true :=
  row286.run_of_fast_segment (by decide) terminal286 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part286_0 part286_4) (combine part286_8 part286_12)) (combine (combine part286_16 part286_20) (combine part286_24 part286_28))) (combine (combine (combine part286_32 part286_36) (combine part286_40 part286_44)) (combine (combine part286_48 part286_52) (combine part286_56 part286_60))))

end Levine.RankThreeLowCharts
