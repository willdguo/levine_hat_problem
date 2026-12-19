import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data03
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal51 (_ : Nat) (s : List Nat) := index51.lookupStars (RankThreeLowData.stars 51) s

theorem tags51 : row51.agrees = true := by kernel_check_true

private theorem part51_0 : Segment (row51.fastSlot terminal51) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part51_4 : Segment (row51.fastSlot terminal51) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part51_8 : Segment (row51.fastSlot terminal51) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part51_12 : Segment (row51.fastSlot terminal51) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part51_16 : Segment (row51.fastSlot terminal51) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part51_20 : Segment (row51.fastSlot terminal51) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part51_24 : Segment (row51.fastSlot terminal51) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part51_28 : Segment (row51.fastSlot terminal51) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part51_32 : Segment (row51.fastSlot terminal51) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part51_36 : Segment (row51.fastSlot terminal51) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part51_40 : Segment (row51.fastSlot terminal51) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part51_44 : Segment (row51.fastSlot terminal51) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part51_48 : Segment (row51.fastSlot terminal51) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part51_52 : Segment (row51.fastSlot terminal51) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part51_56 : Segment (row51.fastSlot terminal51) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part51_60 : Segment (row51.fastSlot terminal51) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay51 : row51.run terminal51 = true :=
  row51.run_of_fast_segment (by decide) terminal51 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part51_0 part51_4) (combine part51_8 part51_12)) (combine (combine part51_16 part51_20) (combine part51_24 part51_28))) (combine (combine (combine part51_32 part51_36) (combine part51_40 part51_44)) (combine (combine part51_48 part51_52) (combine part51_56 part51_60))))

end Levine.RankThreeLowCharts
