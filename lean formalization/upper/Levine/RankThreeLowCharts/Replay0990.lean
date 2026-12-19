import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data44
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal990 (_ : Nat) (s : List Nat) := index990.lookupStars (RankThreeLowData.stars 990) s

theorem tags990 : row990.agrees = true := by kernel_check_true

private theorem part990_0 : Segment (row990.fastSlot terminal990) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part990_4 : Segment (row990.fastSlot terminal990) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part990_8 : Segment (row990.fastSlot terminal990) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part990_12 : Segment (row990.fastSlot terminal990) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part990_16 : Segment (row990.fastSlot terminal990) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part990_20 : Segment (row990.fastSlot terminal990) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part990_24 : Segment (row990.fastSlot terminal990) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part990_28 : Segment (row990.fastSlot terminal990) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part990_32 : Segment (row990.fastSlot terminal990) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part990_36 : Segment (row990.fastSlot terminal990) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part990_40 : Segment (row990.fastSlot terminal990) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part990_44 : Segment (row990.fastSlot terminal990) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part990_48 : Segment (row990.fastSlot terminal990) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part990_52 : Segment (row990.fastSlot terminal990) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part990_56 : Segment (row990.fastSlot terminal990) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part990_60 : Segment (row990.fastSlot terminal990) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay990 : row990.run terminal990 = true :=
  row990.run_of_fast_segment (by decide) terminal990 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part990_0 part990_4) (combine part990_8 part990_12)) (combine (combine part990_16 part990_20) (combine part990_24 part990_28))) (combine (combine (combine part990_32 part990_36) (combine part990_40 part990_44)) (combine (combine part990_48 part990_52) (combine part990_56 part990_60))))

end Levine.RankThreeLowCharts
