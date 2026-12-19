import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data38
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal704 (_ : Nat) (s : List Nat) := index704.lookupStars (RankThreeLowData.stars 704) s

theorem tags704 : row704.agrees = true := by kernel_check_true

private theorem part704_0 : Segment (row704.fastSlot terminal704) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part704_4 : Segment (row704.fastSlot terminal704) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part704_8 : Segment (row704.fastSlot terminal704) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part704_12 : Segment (row704.fastSlot terminal704) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part704_16 : Segment (row704.fastSlot terminal704) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part704_20 : Segment (row704.fastSlot terminal704) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part704_24 : Segment (row704.fastSlot terminal704) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part704_28 : Segment (row704.fastSlot terminal704) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part704_32 : Segment (row704.fastSlot terminal704) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part704_36 : Segment (row704.fastSlot terminal704) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part704_40 : Segment (row704.fastSlot terminal704) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part704_44 : Segment (row704.fastSlot terminal704) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part704_48 : Segment (row704.fastSlot terminal704) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part704_52 : Segment (row704.fastSlot terminal704) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part704_56 : Segment (row704.fastSlot terminal704) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part704_60 : Segment (row704.fastSlot terminal704) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay704 : row704.run terminal704 = true :=
  row704.run_of_fast_segment (by decide) terminal704 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part704_0 part704_4) (combine part704_8 part704_12)) (combine (combine part704_16 part704_20) (combine part704_24 part704_28))) (combine (combine (combine part704_32 part704_36) (combine part704_40 part704_44)) (combine (combine part704_48 part704_52) (combine part704_56 part704_60))))

end Levine.RankThreeLowCharts
