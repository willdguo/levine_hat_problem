import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data11
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal178 (_ : Nat) (s : List Nat) := index178.lookupStars (RankThreeLowData.stars 178) s

theorem tags178 : row178.agrees = true := by kernel_check_true

private theorem part178_0 : Segment (row178.fastSlot terminal178) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part178_4 : Segment (row178.fastSlot terminal178) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part178_8 : Segment (row178.fastSlot terminal178) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part178_12 : Segment (row178.fastSlot terminal178) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part178_16 : Segment (row178.fastSlot terminal178) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part178_20 : Segment (row178.fastSlot terminal178) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part178_24 : Segment (row178.fastSlot terminal178) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part178_28 : Segment (row178.fastSlot terminal178) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part178_32 : Segment (row178.fastSlot terminal178) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part178_36 : Segment (row178.fastSlot terminal178) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part178_40 : Segment (row178.fastSlot terminal178) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part178_44 : Segment (row178.fastSlot terminal178) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part178_48 : Segment (row178.fastSlot terminal178) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part178_52 : Segment (row178.fastSlot terminal178) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part178_56 : Segment (row178.fastSlot terminal178) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part178_60 : Segment (row178.fastSlot terminal178) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay178 : row178.run terminal178 = true :=
  row178.run_of_fast_segment (by decide) terminal178 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part178_0 part178_4) (combine part178_8 part178_12)) (combine (combine part178_16 part178_20) (combine part178_24 part178_28))) (combine (combine (combine part178_32 part178_36) (combine part178_40 part178_44)) (combine (combine part178_48 part178_52) (combine part178_56 part178_60))))

end Levine.RankThreeLowCharts
