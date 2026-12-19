import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data20
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal349 (_ : Nat) (s : List Nat) := index349.lookupStars (RankThreeLowData.stars 349) s

theorem tags349 : row349.agrees = true := by kernel_check_true

private theorem part349_0 : Segment (row349.fastSlot terminal349) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part349_4 : Segment (row349.fastSlot terminal349) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part349_8 : Segment (row349.fastSlot terminal349) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part349_12 : Segment (row349.fastSlot terminal349) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part349_16 : Segment (row349.fastSlot terminal349) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part349_20 : Segment (row349.fastSlot terminal349) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part349_24 : Segment (row349.fastSlot terminal349) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part349_28 : Segment (row349.fastSlot terminal349) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part349_32 : Segment (row349.fastSlot terminal349) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part349_36 : Segment (row349.fastSlot terminal349) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part349_40 : Segment (row349.fastSlot terminal349) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part349_44 : Segment (row349.fastSlot terminal349) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part349_48 : Segment (row349.fastSlot terminal349) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part349_52 : Segment (row349.fastSlot terminal349) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part349_56 : Segment (row349.fastSlot terminal349) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part349_60 : Segment (row349.fastSlot terminal349) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay349 : row349.run terminal349 = true :=
  row349.run_of_fast_segment (by decide) terminal349 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part349_0 part349_4) (combine part349_8 part349_12)) (combine (combine part349_16 part349_20) (combine part349_24 part349_28))) (combine (combine (combine part349_32 part349_36) (combine part349_40 part349_44)) (combine (combine part349_48 part349_52) (combine part349_56 part349_60))))

end Levine.RankThreeLowCharts
