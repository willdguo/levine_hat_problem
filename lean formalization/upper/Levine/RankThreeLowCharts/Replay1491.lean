import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data54
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1491 (_ : Nat) (s : List Nat) := index1491.lookupStars (RankThreeLowData.stars 1491) s

theorem tags1491 : row1491.agrees = true := by kernel_check_true

private theorem part1491_0 : Segment (row1491.fastSlot terminal1491) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1491_4 : Segment (row1491.fastSlot terminal1491) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1491_8 : Segment (row1491.fastSlot terminal1491) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1491_12 : Segment (row1491.fastSlot terminal1491) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1491_16 : Segment (row1491.fastSlot terminal1491) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1491_20 : Segment (row1491.fastSlot terminal1491) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1491_24 : Segment (row1491.fastSlot terminal1491) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1491_28 : Segment (row1491.fastSlot terminal1491) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1491_32 : Segment (row1491.fastSlot terminal1491) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1491_36 : Segment (row1491.fastSlot terminal1491) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1491_40 : Segment (row1491.fastSlot terminal1491) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1491_44 : Segment (row1491.fastSlot terminal1491) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1491_48 : Segment (row1491.fastSlot terminal1491) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1491_52 : Segment (row1491.fastSlot terminal1491) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1491_56 : Segment (row1491.fastSlot terminal1491) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1491_60 : Segment (row1491.fastSlot terminal1491) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1491 : row1491.run terminal1491 = true :=
  row1491.run_of_fast_segment (by decide) terminal1491 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1491_0 part1491_4) (combine part1491_8 part1491_12)) (combine (combine part1491_16 part1491_20) (combine part1491_24 part1491_28))) (combine (combine (combine part1491_32 part1491_36) (combine part1491_40 part1491_44)) (combine (combine part1491_48 part1491_52) (combine part1491_56 part1491_60))))

end Levine.RankThreeLowCharts
