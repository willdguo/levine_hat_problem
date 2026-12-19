import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data22
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal376 (_ : Nat) (s : List Nat) := index376.lookupStars (RankThreeLowData.stars 376) s

theorem tags376 : row376.agrees = true := by kernel_check_true

private theorem part376_0 : Segment (row376.fastSlot terminal376) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part376_4 : Segment (row376.fastSlot terminal376) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part376_8 : Segment (row376.fastSlot terminal376) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part376_12 : Segment (row376.fastSlot terminal376) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part376_16 : Segment (row376.fastSlot terminal376) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part376_20 : Segment (row376.fastSlot terminal376) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part376_24 : Segment (row376.fastSlot terminal376) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part376_28 : Segment (row376.fastSlot terminal376) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part376_32 : Segment (row376.fastSlot terminal376) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part376_36 : Segment (row376.fastSlot terminal376) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part376_40 : Segment (row376.fastSlot terminal376) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part376_44 : Segment (row376.fastSlot terminal376) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part376_48 : Segment (row376.fastSlot terminal376) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part376_52 : Segment (row376.fastSlot terminal376) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part376_56 : Segment (row376.fastSlot terminal376) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part376_60 : Segment (row376.fastSlot terminal376) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay376 : row376.run terminal376 = true :=
  row376.run_of_fast_segment (by decide) terminal376 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part376_0 part376_4) (combine part376_8 part376_12)) (combine (combine part376_16 part376_20) (combine part376_24 part376_28))) (combine (combine (combine part376_32 part376_36) (combine part376_40 part376_44)) (combine (combine part376_48 part376_52) (combine part376_56 part376_60))))

end Levine.RankThreeLowCharts
