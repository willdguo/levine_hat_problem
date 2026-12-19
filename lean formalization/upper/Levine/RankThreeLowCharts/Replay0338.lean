import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data20
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal338 (_ : Nat) (s : List Nat) := index338.lookupStars (RankThreeLowData.stars 338) s

theorem tags338 : row338.agrees = true := by kernel_check_true

private theorem part338_0 : Segment (row338.fastSlot terminal338) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part338_4 : Segment (row338.fastSlot terminal338) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part338_8 : Segment (row338.fastSlot terminal338) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part338_12 : Segment (row338.fastSlot terminal338) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part338_16 : Segment (row338.fastSlot terminal338) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part338_20 : Segment (row338.fastSlot terminal338) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part338_24 : Segment (row338.fastSlot terminal338) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part338_28 : Segment (row338.fastSlot terminal338) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part338_32 : Segment (row338.fastSlot terminal338) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part338_36 : Segment (row338.fastSlot terminal338) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part338_40 : Segment (row338.fastSlot terminal338) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part338_44 : Segment (row338.fastSlot terminal338) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part338_48 : Segment (row338.fastSlot terminal338) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part338_52 : Segment (row338.fastSlot terminal338) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part338_56 : Segment (row338.fastSlot terminal338) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part338_60 : Segment (row338.fastSlot terminal338) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay338 : row338.run terminal338 = true :=
  row338.run_of_fast_segment (by decide) terminal338 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part338_0 part338_4) (combine part338_8 part338_12)) (combine (combine part338_16 part338_20) (combine part338_24 part338_28))) (combine (combine (combine part338_32 part338_36) (combine part338_40 part338_44)) (combine (combine part338_48 part338_52) (combine part338_56 part338_60))))

end Levine.RankThreeLowCharts
