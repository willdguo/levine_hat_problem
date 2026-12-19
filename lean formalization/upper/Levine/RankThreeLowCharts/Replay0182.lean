import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data11
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal182 (_ : Nat) (s : List Nat) := index182.lookupStars (RankThreeLowData.stars 182) s

theorem tags182 : row182.agrees = true := by kernel_check_true

private theorem part182_0 : Segment (row182.fastSlot terminal182) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part182_4 : Segment (row182.fastSlot terminal182) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part182_8 : Segment (row182.fastSlot terminal182) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part182_12 : Segment (row182.fastSlot terminal182) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part182_16 : Segment (row182.fastSlot terminal182) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part182_20 : Segment (row182.fastSlot terminal182) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part182_24 : Segment (row182.fastSlot terminal182) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part182_28 : Segment (row182.fastSlot terminal182) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part182_32 : Segment (row182.fastSlot terminal182) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part182_36 : Segment (row182.fastSlot terminal182) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part182_40 : Segment (row182.fastSlot terminal182) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part182_44 : Segment (row182.fastSlot terminal182) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part182_48 : Segment (row182.fastSlot terminal182) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part182_52 : Segment (row182.fastSlot terminal182) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part182_56 : Segment (row182.fastSlot terminal182) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part182_60 : Segment (row182.fastSlot terminal182) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay182 : row182.run terminal182 = true :=
  row182.run_of_fast_segment (by decide) terminal182 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part182_0 part182_4) (combine part182_8 part182_12)) (combine (combine part182_16 part182_20) (combine part182_24 part182_28))) (combine (combine (combine part182_32 part182_36) (combine part182_40 part182_44)) (combine (combine part182_48 part182_52) (combine part182_56 part182_60))))

end Levine.RankThreeLowCharts
