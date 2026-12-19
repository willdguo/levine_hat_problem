import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data14
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal255 (_ : Nat) (s : List Nat) := index255.lookupStars (RankThreeLowData.stars 255) s

theorem tags255 : row255.agrees = true := by kernel_check_true

private theorem part255_0 : Segment (row255.fastSlot terminal255) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part255_4 : Segment (row255.fastSlot terminal255) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part255_8 : Segment (row255.fastSlot terminal255) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part255_12 : Segment (row255.fastSlot terminal255) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part255_16 : Segment (row255.fastSlot terminal255) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part255_20 : Segment (row255.fastSlot terminal255) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part255_24 : Segment (row255.fastSlot terminal255) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part255_28 : Segment (row255.fastSlot terminal255) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part255_32 : Segment (row255.fastSlot terminal255) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part255_36 : Segment (row255.fastSlot terminal255) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part255_40 : Segment (row255.fastSlot terminal255) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part255_44 : Segment (row255.fastSlot terminal255) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part255_48 : Segment (row255.fastSlot terminal255) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part255_52 : Segment (row255.fastSlot terminal255) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part255_56 : Segment (row255.fastSlot terminal255) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part255_60 : Segment (row255.fastSlot terminal255) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay255 : row255.run terminal255 = true :=
  row255.run_of_fast_segment (by decide) terminal255 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part255_0 part255_4) (combine part255_8 part255_12)) (combine (combine part255_16 part255_20) (combine part255_24 part255_28))) (combine (combine (combine part255_32 part255_36) (combine part255_40 part255_44)) (combine (combine part255_48 part255_52) (combine part255_56 part255_60))))

end Levine.RankThreeLowCharts
