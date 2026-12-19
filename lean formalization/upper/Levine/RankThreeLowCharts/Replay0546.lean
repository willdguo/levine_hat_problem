import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data32
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal546 (_ : Nat) (s : List Nat) := index546.lookupStars (RankThreeLowData.stars 546) s

theorem tags546 : row546.agrees = true := by kernel_check_true

private theorem part546_0 : Segment (row546.fastSlot terminal546) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part546_4 : Segment (row546.fastSlot terminal546) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part546_8 : Segment (row546.fastSlot terminal546) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part546_12 : Segment (row546.fastSlot terminal546) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part546_16 : Segment (row546.fastSlot terminal546) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part546_20 : Segment (row546.fastSlot terminal546) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part546_24 : Segment (row546.fastSlot terminal546) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part546_28 : Segment (row546.fastSlot terminal546) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part546_32 : Segment (row546.fastSlot terminal546) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part546_36 : Segment (row546.fastSlot terminal546) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part546_40 : Segment (row546.fastSlot terminal546) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part546_44 : Segment (row546.fastSlot terminal546) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part546_48 : Segment (row546.fastSlot terminal546) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part546_52 : Segment (row546.fastSlot terminal546) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part546_56 : Segment (row546.fastSlot terminal546) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part546_60 : Segment (row546.fastSlot terminal546) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay546 : row546.run terminal546 = true :=
  row546.run_of_fast_segment (by decide) terminal546 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part546_0 part546_4) (combine part546_8 part546_12)) (combine (combine part546_16 part546_20) (combine part546_24 part546_28))) (combine (combine (combine part546_32 part546_36) (combine part546_40 part546_44)) (combine (combine part546_48 part546_52) (combine part546_56 part546_60))))

end Levine.RankThreeLowCharts
