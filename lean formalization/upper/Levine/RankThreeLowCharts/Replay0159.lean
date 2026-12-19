import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data10
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal159 (_ : Nat) (s : List Nat) := index159.lookupStars (RankThreeLowData.stars 159) s

theorem tags159 : row159.agrees = true := by kernel_check_true

private theorem part159_0 : Segment (row159.fastSlot terminal159) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part159_4 : Segment (row159.fastSlot terminal159) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part159_8 : Segment (row159.fastSlot terminal159) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part159_12 : Segment (row159.fastSlot terminal159) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part159_16 : Segment (row159.fastSlot terminal159) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part159_20 : Segment (row159.fastSlot terminal159) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part159_24 : Segment (row159.fastSlot terminal159) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part159_28 : Segment (row159.fastSlot terminal159) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part159_32 : Segment (row159.fastSlot terminal159) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part159_36 : Segment (row159.fastSlot terminal159) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part159_40 : Segment (row159.fastSlot terminal159) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part159_44 : Segment (row159.fastSlot terminal159) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part159_48 : Segment (row159.fastSlot terminal159) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part159_52 : Segment (row159.fastSlot terminal159) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part159_56 : Segment (row159.fastSlot terminal159) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part159_60 : Segment (row159.fastSlot terminal159) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay159 : row159.run terminal159 = true :=
  row159.run_of_fast_segment (by decide) terminal159 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part159_0 part159_4) (combine part159_8 part159_12)) (combine (combine part159_16 part159_20) (combine part159_24 part159_28))) (combine (combine (combine part159_32 part159_36) (combine part159_40 part159_44)) (combine (combine part159_48 part159_52) (combine part159_56 part159_60))))

end Levine.RankThreeLowCharts
