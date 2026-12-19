import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data42
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal896 (_ : Nat) (s : List Nat) := index896.lookupStars (RankThreeLowData.stars 896) s

theorem tags896 : row896.agrees = true := by kernel_check_true

private theorem part896_0 : Segment (row896.fastSlot terminal896) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part896_4 : Segment (row896.fastSlot terminal896) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part896_8 : Segment (row896.fastSlot terminal896) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part896_12 : Segment (row896.fastSlot terminal896) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part896_16 : Segment (row896.fastSlot terminal896) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part896_20 : Segment (row896.fastSlot terminal896) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part896_24 : Segment (row896.fastSlot terminal896) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part896_28 : Segment (row896.fastSlot terminal896) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part896_32 : Segment (row896.fastSlot terminal896) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part896_36 : Segment (row896.fastSlot terminal896) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part896_40 : Segment (row896.fastSlot terminal896) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part896_44 : Segment (row896.fastSlot terminal896) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part896_48 : Segment (row896.fastSlot terminal896) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part896_52 : Segment (row896.fastSlot terminal896) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part896_56 : Segment (row896.fastSlot terminal896) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part896_60 : Segment (row896.fastSlot terminal896) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay896 : row896.run terminal896 = true :=
  row896.run_of_fast_segment (by decide) terminal896 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part896_0 part896_4) (combine part896_8 part896_12)) (combine (combine part896_16 part896_20) (combine part896_24 part896_28))) (combine (combine (combine part896_32 part896_36) (combine part896_40 part896_44)) (combine (combine part896_48 part896_52) (combine part896_56 part896_60))))

end Levine.RankThreeLowCharts
