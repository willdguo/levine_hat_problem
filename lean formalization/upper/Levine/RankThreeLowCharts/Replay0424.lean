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

def terminal424 (_ : Nat) (s : List Nat) := index424.lookupStars (RankThreeLowData.stars 424) s

theorem tags424 : row424.agrees = true := by kernel_check_true

private theorem part424_0 : Segment (row424.fastSlot terminal424) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part424_4 : Segment (row424.fastSlot terminal424) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part424_8 : Segment (row424.fastSlot terminal424) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part424_12 : Segment (row424.fastSlot terminal424) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part424_16 : Segment (row424.fastSlot terminal424) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part424_20 : Segment (row424.fastSlot terminal424) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part424_24 : Segment (row424.fastSlot terminal424) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part424_28 : Segment (row424.fastSlot terminal424) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part424_32 : Segment (row424.fastSlot terminal424) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part424_36 : Segment (row424.fastSlot terminal424) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part424_40 : Segment (row424.fastSlot terminal424) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part424_44 : Segment (row424.fastSlot terminal424) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part424_48 : Segment (row424.fastSlot terminal424) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part424_52 : Segment (row424.fastSlot terminal424) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part424_56 : Segment (row424.fastSlot terminal424) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part424_60 : Segment (row424.fastSlot terminal424) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay424 : row424.run terminal424 = true :=
  row424.run_of_fast_segment (by decide) terminal424 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part424_0 part424_4) (combine part424_8 part424_12)) (combine (combine part424_16 part424_20) (combine part424_24 part424_28))) (combine (combine (combine part424_32 part424_36) (combine part424_40 part424_44)) (combine (combine part424_48 part424_52) (combine part424_56 part424_60))))

end Levine.RankThreeLowCharts
