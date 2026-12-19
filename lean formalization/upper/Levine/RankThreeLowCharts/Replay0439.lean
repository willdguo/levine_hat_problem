import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data26
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal439 (_ : Nat) (s : List Nat) := index439.lookupStars (RankThreeLowData.stars 439) s

theorem tags439 : row439.agrees = true := by kernel_check_true

private theorem part439_0 : Segment (row439.fastSlot terminal439) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part439_4 : Segment (row439.fastSlot terminal439) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part439_8 : Segment (row439.fastSlot terminal439) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part439_12 : Segment (row439.fastSlot terminal439) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part439_16 : Segment (row439.fastSlot terminal439) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part439_20 : Segment (row439.fastSlot terminal439) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part439_24 : Segment (row439.fastSlot terminal439) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part439_28 : Segment (row439.fastSlot terminal439) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part439_32 : Segment (row439.fastSlot terminal439) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part439_36 : Segment (row439.fastSlot terminal439) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part439_40 : Segment (row439.fastSlot terminal439) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part439_44 : Segment (row439.fastSlot terminal439) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part439_48 : Segment (row439.fastSlot terminal439) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part439_52 : Segment (row439.fastSlot terminal439) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part439_56 : Segment (row439.fastSlot terminal439) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part439_60 : Segment (row439.fastSlot terminal439) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay439 : row439.run terminal439 = true :=
  row439.run_of_fast_segment (by decide) terminal439 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part439_0 part439_4) (combine part439_8 part439_12)) (combine (combine part439_16 part439_20) (combine part439_24 part439_28))) (combine (combine (combine part439_32 part439_36) (combine part439_40 part439_44)) (combine (combine part439_48 part439_52) (combine part439_56 part439_60))))

end Levine.RankThreeLowCharts
