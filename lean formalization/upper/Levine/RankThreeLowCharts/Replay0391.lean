import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data23
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal391 (_ : Nat) (s : List Nat) := index391.lookupStars (RankThreeLowData.stars 391) s

theorem tags391 : row391.agrees = true := by kernel_check_true

private theorem part391_0 : Segment (row391.fastSlot terminal391) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part391_4 : Segment (row391.fastSlot terminal391) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part391_8 : Segment (row391.fastSlot terminal391) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part391_12 : Segment (row391.fastSlot terminal391) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part391_16 : Segment (row391.fastSlot terminal391) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part391_20 : Segment (row391.fastSlot terminal391) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part391_24 : Segment (row391.fastSlot terminal391) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part391_28 : Segment (row391.fastSlot terminal391) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part391_32 : Segment (row391.fastSlot terminal391) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part391_36 : Segment (row391.fastSlot terminal391) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part391_40 : Segment (row391.fastSlot terminal391) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part391_44 : Segment (row391.fastSlot terminal391) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part391_48 : Segment (row391.fastSlot terminal391) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part391_52 : Segment (row391.fastSlot terminal391) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part391_56 : Segment (row391.fastSlot terminal391) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part391_60 : Segment (row391.fastSlot terminal391) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay391 : row391.run terminal391 = true :=
  row391.run_of_fast_segment (by decide) terminal391 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part391_0 part391_4) (combine part391_8 part391_12)) (combine (combine part391_16 part391_20) (combine part391_24 part391_28))) (combine (combine (combine part391_32 part391_36) (combine part391_40 part391_44)) (combine (combine part391_48 part391_52) (combine part391_56 part391_60))))

end Levine.RankThreeLowCharts
