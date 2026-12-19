import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data08
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal123 (_ : Nat) (s : List Nat) := index123.lookupStars (RankThreeLowData.stars 123) s

theorem tags123 : row123.agrees = true := by kernel_check_true

private theorem part123_0 : Segment (row123.fastSlot terminal123) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part123_4 : Segment (row123.fastSlot terminal123) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part123_8 : Segment (row123.fastSlot terminal123) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part123_12 : Segment (row123.fastSlot terminal123) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part123_16 : Segment (row123.fastSlot terminal123) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part123_20 : Segment (row123.fastSlot terminal123) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part123_24 : Segment (row123.fastSlot terminal123) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part123_28 : Segment (row123.fastSlot terminal123) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part123_32 : Segment (row123.fastSlot terminal123) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part123_36 : Segment (row123.fastSlot terminal123) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part123_40 : Segment (row123.fastSlot terminal123) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part123_44 : Segment (row123.fastSlot terminal123) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part123_48 : Segment (row123.fastSlot terminal123) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part123_52 : Segment (row123.fastSlot terminal123) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part123_56 : Segment (row123.fastSlot terminal123) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part123_60 : Segment (row123.fastSlot terminal123) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay123 : row123.run terminal123 = true :=
  row123.run_of_fast_segment (by decide) terminal123 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part123_0 part123_4) (combine part123_8 part123_12)) (combine (combine part123_16 part123_20) (combine part123_24 part123_28))) (combine (combine (combine part123_32 part123_36) (combine part123_40 part123_44)) (combine (combine part123_48 part123_52) (combine part123_56 part123_60))))

end Levine.RankThreeLowCharts
