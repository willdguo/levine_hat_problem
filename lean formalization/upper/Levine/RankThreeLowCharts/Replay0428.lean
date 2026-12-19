import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data25
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal428 (_ : Nat) (s : List Nat) := index428.lookupStars (RankThreeLowData.stars 428) s

theorem tags428 : row428.agrees = true := by kernel_check_true

private theorem part428_0 : Segment (row428.fastSlot terminal428) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part428_4 : Segment (row428.fastSlot terminal428) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part428_8 : Segment (row428.fastSlot terminal428) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part428_12 : Segment (row428.fastSlot terminal428) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part428_16 : Segment (row428.fastSlot terminal428) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part428_20 : Segment (row428.fastSlot terminal428) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part428_24 : Segment (row428.fastSlot terminal428) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part428_28 : Segment (row428.fastSlot terminal428) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part428_32 : Segment (row428.fastSlot terminal428) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part428_36 : Segment (row428.fastSlot terminal428) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part428_40 : Segment (row428.fastSlot terminal428) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part428_44 : Segment (row428.fastSlot terminal428) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part428_48 : Segment (row428.fastSlot terminal428) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part428_52 : Segment (row428.fastSlot terminal428) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part428_56 : Segment (row428.fastSlot terminal428) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part428_60 : Segment (row428.fastSlot terminal428) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay428 : row428.run terminal428 = true :=
  row428.run_of_fast_segment (by decide) terminal428 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part428_0 part428_4) (combine part428_8 part428_12)) (combine (combine part428_16 part428_20) (combine part428_24 part428_28))) (combine (combine (combine part428_32 part428_36) (combine part428_40 part428_44)) (combine (combine part428_48 part428_52) (combine part428_56 part428_60))))

end Levine.RankThreeLowCharts
