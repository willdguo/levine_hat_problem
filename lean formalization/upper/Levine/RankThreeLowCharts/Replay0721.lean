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

def terminal721 (_ : Nat) (s : List Nat) := index721.lookupStars (RankThreeLowData.stars 721) s

theorem tags721 : row721.agrees = true := by kernel_check_true

private theorem part721_0 : Segment (row721.fastSlot terminal721) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part721_4 : Segment (row721.fastSlot terminal721) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part721_8 : Segment (row721.fastSlot terminal721) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part721_12 : Segment (row721.fastSlot terminal721) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part721_16 : Segment (row721.fastSlot terminal721) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part721_20 : Segment (row721.fastSlot terminal721) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part721_24 : Segment (row721.fastSlot terminal721) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part721_28 : Segment (row721.fastSlot terminal721) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part721_32 : Segment (row721.fastSlot terminal721) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part721_36 : Segment (row721.fastSlot terminal721) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part721_40 : Segment (row721.fastSlot terminal721) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part721_44 : Segment (row721.fastSlot terminal721) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part721_48 : Segment (row721.fastSlot terminal721) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part721_52 : Segment (row721.fastSlot terminal721) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part721_56 : Segment (row721.fastSlot terminal721) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part721_60 : Segment (row721.fastSlot terminal721) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay721 : row721.run terminal721 = true :=
  row721.run_of_fast_segment (by decide) terminal721 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part721_0 part721_4) (combine part721_8 part721_12)) (combine (combine part721_16 part721_20) (combine part721_24 part721_28))) (combine (combine (combine part721_32 part721_36) (combine part721_40 part721_44)) (combine (combine part721_48 part721_52) (combine part721_56 part721_60))))

end Levine.RankThreeLowCharts
