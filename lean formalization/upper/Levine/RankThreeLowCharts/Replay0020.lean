import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data01
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal20 (_ : Nat) (s : List Nat) := index20.lookupStars (RankThreeLowData.stars 20) s

theorem tags20 : row20.agrees = true := by kernel_check_true

private theorem part20_0 : Segment (row20.fastSlot terminal20) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part20_4 : Segment (row20.fastSlot terminal20) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part20_8 : Segment (row20.fastSlot terminal20) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part20_12 : Segment (row20.fastSlot terminal20) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part20_16 : Segment (row20.fastSlot terminal20) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part20_20 : Segment (row20.fastSlot terminal20) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part20_24 : Segment (row20.fastSlot terminal20) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part20_28 : Segment (row20.fastSlot terminal20) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part20_32 : Segment (row20.fastSlot terminal20) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part20_36 : Segment (row20.fastSlot terminal20) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part20_40 : Segment (row20.fastSlot terminal20) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part20_44 : Segment (row20.fastSlot terminal20) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part20_48 : Segment (row20.fastSlot terminal20) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part20_52 : Segment (row20.fastSlot terminal20) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part20_56 : Segment (row20.fastSlot terminal20) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part20_60 : Segment (row20.fastSlot terminal20) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay20 : row20.run terminal20 = true :=
  row20.run_of_fast_segment (by decide) terminal20 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part20_0 part20_4) (combine part20_8 part20_12)) (combine (combine part20_16 part20_20) (combine part20_24 part20_28))) (combine (combine (combine part20_32 part20_36) (combine part20_40 part20_44)) (combine (combine part20_48 part20_52) (combine part20_56 part20_60))))

end Levine.RankThreeLowCharts
