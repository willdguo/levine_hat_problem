import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data12
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal188 (_ : Nat) (s : List Nat) := index188.lookupStars (RankThreeLowData.stars 188) s

theorem tags188 : row188.agrees = true := by kernel_check_true

private theorem part188_0 : Segment (row188.fastSlot terminal188) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part188_4 : Segment (row188.fastSlot terminal188) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part188_8 : Segment (row188.fastSlot terminal188) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part188_12 : Segment (row188.fastSlot terminal188) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part188_16 : Segment (row188.fastSlot terminal188) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part188_20 : Segment (row188.fastSlot terminal188) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part188_24 : Segment (row188.fastSlot terminal188) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part188_28 : Segment (row188.fastSlot terminal188) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part188_32 : Segment (row188.fastSlot terminal188) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part188_36 : Segment (row188.fastSlot terminal188) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part188_40 : Segment (row188.fastSlot terminal188) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part188_44 : Segment (row188.fastSlot terminal188) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part188_48 : Segment (row188.fastSlot terminal188) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part188_52 : Segment (row188.fastSlot terminal188) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part188_56 : Segment (row188.fastSlot terminal188) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part188_60 : Segment (row188.fastSlot terminal188) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay188 : row188.run terminal188 = true :=
  row188.run_of_fast_segment (by decide) terminal188 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part188_0 part188_4) (combine part188_8 part188_12)) (combine (combine part188_16 part188_20) (combine part188_24 part188_28))) (combine (combine (combine part188_32 part188_36) (combine part188_40 part188_44)) (combine (combine part188_48 part188_52) (combine part188_56 part188_60))))

end Levine.RankThreeLowCharts
