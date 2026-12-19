import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data50
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1232 (_ : Nat) (s : List Nat) := index1232.lookupStars (RankThreeLowData.stars 1232) s

theorem tags1232 : row1232.agrees = true := by kernel_check_true

private theorem part1232_0 : Segment (row1232.fastSlot terminal1232) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1232_4 : Segment (row1232.fastSlot terminal1232) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1232_8 : Segment (row1232.fastSlot terminal1232) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1232_12 : Segment (row1232.fastSlot terminal1232) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1232_16 : Segment (row1232.fastSlot terminal1232) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1232_20 : Segment (row1232.fastSlot terminal1232) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1232_24 : Segment (row1232.fastSlot terminal1232) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1232_28 : Segment (row1232.fastSlot terminal1232) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1232_32 : Segment (row1232.fastSlot terminal1232) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1232_36 : Segment (row1232.fastSlot terminal1232) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1232_40 : Segment (row1232.fastSlot terminal1232) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1232_44 : Segment (row1232.fastSlot terminal1232) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1232_48 : Segment (row1232.fastSlot terminal1232) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1232_52 : Segment (row1232.fastSlot terminal1232) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1232_56 : Segment (row1232.fastSlot terminal1232) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1232_60 : Segment (row1232.fastSlot terminal1232) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1232 : row1232.run terminal1232 = true :=
  row1232.run_of_fast_segment (by decide) terminal1232 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1232_0 part1232_4) (combine part1232_8 part1232_12)) (combine (combine part1232_16 part1232_20) (combine part1232_24 part1232_28))) (combine (combine (combine part1232_32 part1232_36) (combine part1232_40 part1232_44)) (combine (combine part1232_48 part1232_52) (combine part1232_56 part1232_60))))

end Levine.RankThreeLowCharts
