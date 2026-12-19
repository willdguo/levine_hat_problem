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

def terminal1169 (_ : Nat) (s : List Nat) := index1169.lookupStars (RankThreeLowData.stars 1169) s

theorem tags1169 : row1169.agrees = true := by kernel_check_true

private theorem part1169_0 : Segment (row1169.fastSlot terminal1169) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1169_4 : Segment (row1169.fastSlot terminal1169) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1169_8 : Segment (row1169.fastSlot terminal1169) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1169_12 : Segment (row1169.fastSlot terminal1169) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1169_16 : Segment (row1169.fastSlot terminal1169) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1169_20 : Segment (row1169.fastSlot terminal1169) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1169_24 : Segment (row1169.fastSlot terminal1169) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1169_28 : Segment (row1169.fastSlot terminal1169) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1169_32 : Segment (row1169.fastSlot terminal1169) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1169_36 : Segment (row1169.fastSlot terminal1169) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1169_40 : Segment (row1169.fastSlot terminal1169) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1169_44 : Segment (row1169.fastSlot terminal1169) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1169_48 : Segment (row1169.fastSlot terminal1169) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1169_52 : Segment (row1169.fastSlot terminal1169) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1169_56 : Segment (row1169.fastSlot terminal1169) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1169_60 : Segment (row1169.fastSlot terminal1169) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1169 : row1169.run terminal1169 = true :=
  row1169.run_of_fast_segment (by decide) terminal1169 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1169_0 part1169_4) (combine part1169_8 part1169_12)) (combine (combine part1169_16 part1169_20) (combine part1169_24 part1169_28))) (combine (combine (combine part1169_32 part1169_36) (combine part1169_40 part1169_44)) (combine (combine part1169_48 part1169_52) (combine part1169_56 part1169_60))))

end Levine.RankThreeLowCharts
