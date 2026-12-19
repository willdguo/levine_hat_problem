import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data49
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1175 (_ : Nat) (s : List Nat) := index1175.lookupStars (RankThreeLowData.stars 1175) s

theorem tags1175 : row1175.agrees = true := by kernel_check_true

private theorem part1175_0 : Segment (row1175.fastSlot terminal1175) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1175_4 : Segment (row1175.fastSlot terminal1175) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1175_8 : Segment (row1175.fastSlot terminal1175) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1175_12 : Segment (row1175.fastSlot terminal1175) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1175_16 : Segment (row1175.fastSlot terminal1175) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1175_20 : Segment (row1175.fastSlot terminal1175) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1175_24 : Segment (row1175.fastSlot terminal1175) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1175_28 : Segment (row1175.fastSlot terminal1175) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1175_32 : Segment (row1175.fastSlot terminal1175) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1175_36 : Segment (row1175.fastSlot terminal1175) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1175_40 : Segment (row1175.fastSlot terminal1175) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1175_44 : Segment (row1175.fastSlot terminal1175) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1175_48 : Segment (row1175.fastSlot terminal1175) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1175_52 : Segment (row1175.fastSlot terminal1175) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1175_56 : Segment (row1175.fastSlot terminal1175) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1175_60 : Segment (row1175.fastSlot terminal1175) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1175 : row1175.run terminal1175 = true :=
  row1175.run_of_fast_segment (by decide) terminal1175 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1175_0 part1175_4) (combine part1175_8 part1175_12)) (combine (combine part1175_16 part1175_20) (combine part1175_24 part1175_28))) (combine (combine (combine part1175_32 part1175_36) (combine part1175_40 part1175_44)) (combine (combine part1175_48 part1175_52) (combine part1175_56 part1175_60))))

end Levine.RankThreeLowCharts
