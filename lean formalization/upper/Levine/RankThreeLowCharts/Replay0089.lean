import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data06
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal89 (_ : Nat) (s : List Nat) := index89.lookupStars (RankThreeLowData.stars 89) s

theorem tags89 : row89.agrees = true := by kernel_check_true

private theorem part89_0 : Segment (row89.fastSlot terminal89) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part89_4 : Segment (row89.fastSlot terminal89) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part89_8 : Segment (row89.fastSlot terminal89) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part89_12 : Segment (row89.fastSlot terminal89) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part89_16 : Segment (row89.fastSlot terminal89) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part89_20 : Segment (row89.fastSlot terminal89) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part89_24 : Segment (row89.fastSlot terminal89) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part89_28 : Segment (row89.fastSlot terminal89) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part89_32 : Segment (row89.fastSlot terminal89) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part89_36 : Segment (row89.fastSlot terminal89) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part89_40 : Segment (row89.fastSlot terminal89) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part89_44 : Segment (row89.fastSlot terminal89) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part89_48 : Segment (row89.fastSlot terminal89) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part89_52 : Segment (row89.fastSlot terminal89) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part89_56 : Segment (row89.fastSlot terminal89) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part89_60 : Segment (row89.fastSlot terminal89) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay89 : row89.run terminal89 = true :=
  row89.run_of_fast_segment (by decide) terminal89 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part89_0 part89_4) (combine part89_8 part89_12)) (combine (combine part89_16 part89_20) (combine part89_24 part89_28))) (combine (combine (combine part89_32 part89_36) (combine part89_40 part89_44)) (combine (combine part89_48 part89_52) (combine part89_56 part89_60))))

end Levine.RankThreeLowCharts
