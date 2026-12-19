import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data21
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal358 (_ : Nat) (s : List Nat) := index358.lookupStars (RankThreeLowData.stars 358) s

theorem tags358 : row358.agrees = true := by kernel_check_true

private theorem part358_0 : Segment (row358.fastSlot terminal358) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part358_4 : Segment (row358.fastSlot terminal358) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part358_8 : Segment (row358.fastSlot terminal358) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part358_12 : Segment (row358.fastSlot terminal358) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part358_16 : Segment (row358.fastSlot terminal358) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part358_20 : Segment (row358.fastSlot terminal358) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part358_24 : Segment (row358.fastSlot terminal358) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part358_28 : Segment (row358.fastSlot terminal358) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part358_32 : Segment (row358.fastSlot terminal358) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part358_36 : Segment (row358.fastSlot terminal358) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part358_40 : Segment (row358.fastSlot terminal358) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part358_44 : Segment (row358.fastSlot terminal358) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part358_48 : Segment (row358.fastSlot terminal358) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part358_52 : Segment (row358.fastSlot terminal358) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part358_56 : Segment (row358.fastSlot terminal358) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part358_60 : Segment (row358.fastSlot terminal358) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay358 : row358.run terminal358 = true :=
  row358.run_of_fast_segment (by decide) terminal358 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part358_0 part358_4) (combine part358_8 part358_12)) (combine (combine part358_16 part358_20) (combine part358_24 part358_28))) (combine (combine (combine part358_32 part358_36) (combine part358_40 part358_44)) (combine (combine part358_48 part358_52) (combine part358_56 part358_60))))

end Levine.RankThreeLowCharts
