import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data31
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal522 (_ : Nat) (s : List Nat) := index522.lookupStars (RankThreeLowData.stars 522) s

theorem tags522 : row522.agrees = true := by kernel_check_true

private theorem part522_0 : Segment (row522.fastSlot terminal522) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part522_4 : Segment (row522.fastSlot terminal522) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part522_8 : Segment (row522.fastSlot terminal522) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part522_12 : Segment (row522.fastSlot terminal522) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part522_16 : Segment (row522.fastSlot terminal522) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part522_20 : Segment (row522.fastSlot terminal522) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part522_24 : Segment (row522.fastSlot terminal522) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part522_28 : Segment (row522.fastSlot terminal522) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part522_32 : Segment (row522.fastSlot terminal522) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part522_36 : Segment (row522.fastSlot terminal522) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part522_40 : Segment (row522.fastSlot terminal522) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part522_44 : Segment (row522.fastSlot terminal522) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part522_48 : Segment (row522.fastSlot terminal522) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part522_52 : Segment (row522.fastSlot terminal522) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part522_56 : Segment (row522.fastSlot terminal522) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part522_60 : Segment (row522.fastSlot terminal522) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay522 : row522.run terminal522 = true :=
  row522.run_of_fast_segment (by decide) terminal522 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part522_0 part522_4) (combine part522_8 part522_12)) (combine (combine part522_16 part522_20) (combine part522_24 part522_28))) (combine (combine (combine part522_32 part522_36) (combine part522_40 part522_44)) (combine (combine part522_48 part522_52) (combine part522_56 part522_60))))

end Levine.RankThreeLowCharts
