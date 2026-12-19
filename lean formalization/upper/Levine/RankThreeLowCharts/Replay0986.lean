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

def terminal986 (_ : Nat) (s : List Nat) := index986.lookupStars (RankThreeLowData.stars 986) s

theorem tags986 : row986.agrees = true := by kernel_check_true

private theorem part986_0 : Segment (row986.fastSlot terminal986) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part986_4 : Segment (row986.fastSlot terminal986) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part986_8 : Segment (row986.fastSlot terminal986) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part986_12 : Segment (row986.fastSlot terminal986) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part986_16 : Segment (row986.fastSlot terminal986) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part986_20 : Segment (row986.fastSlot terminal986) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part986_24 : Segment (row986.fastSlot terminal986) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part986_28 : Segment (row986.fastSlot terminal986) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part986_32 : Segment (row986.fastSlot terminal986) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part986_36 : Segment (row986.fastSlot terminal986) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part986_40 : Segment (row986.fastSlot terminal986) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part986_44 : Segment (row986.fastSlot terminal986) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part986_48 : Segment (row986.fastSlot terminal986) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part986_52 : Segment (row986.fastSlot terminal986) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part986_56 : Segment (row986.fastSlot terminal986) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part986_60 : Segment (row986.fastSlot terminal986) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay986 : row986.run terminal986 = true :=
  row986.run_of_fast_segment (by decide) terminal986 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part986_0 part986_4) (combine part986_8 part986_12)) (combine (combine part986_16 part986_20) (combine part986_24 part986_28))) (combine (combine (combine part986_32 part986_36) (combine part986_40 part986_44)) (combine (combine part986_48 part986_52) (combine part986_56 part986_60))))

end Levine.RankThreeLowCharts
