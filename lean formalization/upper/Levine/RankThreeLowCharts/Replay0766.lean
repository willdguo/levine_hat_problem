import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data39
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal766 (_ : Nat) (s : List Nat) := index766.lookupStars (RankThreeLowData.stars 766) s

theorem tags766 : row766.agrees = true := by kernel_check_true

private theorem part766_0 : Segment (row766.fastSlot terminal766) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part766_4 : Segment (row766.fastSlot terminal766) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part766_8 : Segment (row766.fastSlot terminal766) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part766_12 : Segment (row766.fastSlot terminal766) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part766_16 : Segment (row766.fastSlot terminal766) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part766_20 : Segment (row766.fastSlot terminal766) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part766_24 : Segment (row766.fastSlot terminal766) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part766_28 : Segment (row766.fastSlot terminal766) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part766_32 : Segment (row766.fastSlot terminal766) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part766_36 : Segment (row766.fastSlot terminal766) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part766_40 : Segment (row766.fastSlot terminal766) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part766_44 : Segment (row766.fastSlot terminal766) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part766_48 : Segment (row766.fastSlot terminal766) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part766_52 : Segment (row766.fastSlot terminal766) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part766_56 : Segment (row766.fastSlot terminal766) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part766_60 : Segment (row766.fastSlot terminal766) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay766 : row766.run terminal766 = true :=
  row766.run_of_fast_segment (by decide) terminal766 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part766_0 part766_4) (combine part766_8 part766_12)) (combine (combine part766_16 part766_20) (combine part766_24 part766_28))) (combine (combine (combine part766_32 part766_36) (combine part766_40 part766_44)) (combine (combine part766_48 part766_52) (combine part766_56 part766_60))))

end Levine.RankThreeLowCharts
