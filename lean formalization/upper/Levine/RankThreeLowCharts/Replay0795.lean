import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data40
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal795 (_ : Nat) (s : List Nat) := index795.lookupStars (RankThreeLowData.stars 795) s

theorem tags795 : row795.agrees = true := by kernel_check_true

private theorem part795_0 : Segment (row795.fastSlot terminal795) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part795_4 : Segment (row795.fastSlot terminal795) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part795_8 : Segment (row795.fastSlot terminal795) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part795_12 : Segment (row795.fastSlot terminal795) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part795_16 : Segment (row795.fastSlot terminal795) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part795_20 : Segment (row795.fastSlot terminal795) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part795_24 : Segment (row795.fastSlot terminal795) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part795_28 : Segment (row795.fastSlot terminal795) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part795_32 : Segment (row795.fastSlot terminal795) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part795_36 : Segment (row795.fastSlot terminal795) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part795_40 : Segment (row795.fastSlot terminal795) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part795_44 : Segment (row795.fastSlot terminal795) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part795_48 : Segment (row795.fastSlot terminal795) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part795_52 : Segment (row795.fastSlot terminal795) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part795_56 : Segment (row795.fastSlot terminal795) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part795_60 : Segment (row795.fastSlot terminal795) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay795 : row795.run terminal795 = true :=
  row795.run_of_fast_segment (by decide) terminal795 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part795_0 part795_4) (combine part795_8 part795_12)) (combine (combine part795_16 part795_20) (combine part795_24 part795_28))) (combine (combine (combine part795_32 part795_36) (combine part795_40 part795_44)) (combine (combine part795_48 part795_52) (combine part795_56 part795_60))))

end Levine.RankThreeLowCharts
