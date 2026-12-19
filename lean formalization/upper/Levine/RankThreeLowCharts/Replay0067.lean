import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data04
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal67 (_ : Nat) (s : List Nat) := index67.lookupStars (RankThreeLowData.stars 67) s

theorem tags67 : row67.agrees = true := by kernel_check_true

private theorem part67_0 : Segment (row67.fastSlot terminal67) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part67_4 : Segment (row67.fastSlot terminal67) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part67_8 : Segment (row67.fastSlot terminal67) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part67_12 : Segment (row67.fastSlot terminal67) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part67_16 : Segment (row67.fastSlot terminal67) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part67_20 : Segment (row67.fastSlot terminal67) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part67_24 : Segment (row67.fastSlot terminal67) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part67_28 : Segment (row67.fastSlot terminal67) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part67_32 : Segment (row67.fastSlot terminal67) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part67_36 : Segment (row67.fastSlot terminal67) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part67_40 : Segment (row67.fastSlot terminal67) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part67_44 : Segment (row67.fastSlot terminal67) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part67_48 : Segment (row67.fastSlot terminal67) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part67_52 : Segment (row67.fastSlot terminal67) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part67_56 : Segment (row67.fastSlot terminal67) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part67_60 : Segment (row67.fastSlot terminal67) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay67 : row67.run terminal67 = true :=
  row67.run_of_fast_segment (by decide) terminal67 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part67_0 part67_4) (combine part67_8 part67_12)) (combine (combine part67_16 part67_20) (combine part67_24 part67_28))) (combine (combine (combine part67_32 part67_36) (combine part67_40 part67_44)) (combine (combine part67_48 part67_52) (combine part67_56 part67_60))))

end Levine.RankThreeLowCharts
