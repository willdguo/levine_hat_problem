import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data42
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal887 (_ : Nat) (s : List Nat) := index887.lookupStars (RankThreeLowData.stars 887) s

theorem tags887 : row887.agrees = true := by kernel_check_true

private theorem part887_0 : Segment (row887.fastSlot terminal887) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part887_4 : Segment (row887.fastSlot terminal887) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part887_8 : Segment (row887.fastSlot terminal887) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part887_12 : Segment (row887.fastSlot terminal887) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part887_16 : Segment (row887.fastSlot terminal887) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part887_20 : Segment (row887.fastSlot terminal887) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part887_24 : Segment (row887.fastSlot terminal887) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part887_28 : Segment (row887.fastSlot terminal887) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part887_32 : Segment (row887.fastSlot terminal887) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part887_36 : Segment (row887.fastSlot terminal887) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part887_40 : Segment (row887.fastSlot terminal887) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part887_44 : Segment (row887.fastSlot terminal887) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part887_48 : Segment (row887.fastSlot terminal887) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part887_52 : Segment (row887.fastSlot terminal887) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part887_56 : Segment (row887.fastSlot terminal887) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part887_60 : Segment (row887.fastSlot terminal887) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay887 : row887.run terminal887 = true :=
  row887.run_of_fast_segment (by decide) terminal887 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part887_0 part887_4) (combine part887_8 part887_12)) (combine (combine part887_16 part887_20) (combine part887_24 part887_28))) (combine (combine (combine part887_32 part887_36) (combine part887_40 part887_44)) (combine (combine part887_48 part887_52) (combine part887_56 part887_60))))

end Levine.RankThreeLowCharts
