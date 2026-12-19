import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data26
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal438 (_ : Nat) (s : List Nat) := index438.lookupStars (RankThreeLowData.stars 438) s

theorem tags438 : row438.agrees = true := by kernel_check_true

private theorem part438_0 : Segment (row438.fastSlot terminal438) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part438_4 : Segment (row438.fastSlot terminal438) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part438_8 : Segment (row438.fastSlot terminal438) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part438_12 : Segment (row438.fastSlot terminal438) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part438_16 : Segment (row438.fastSlot terminal438) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part438_20 : Segment (row438.fastSlot terminal438) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part438_24 : Segment (row438.fastSlot terminal438) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part438_28 : Segment (row438.fastSlot terminal438) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part438_32 : Segment (row438.fastSlot terminal438) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part438_36 : Segment (row438.fastSlot terminal438) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part438_40 : Segment (row438.fastSlot terminal438) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part438_44 : Segment (row438.fastSlot terminal438) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part438_48 : Segment (row438.fastSlot terminal438) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part438_52 : Segment (row438.fastSlot terminal438) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part438_56 : Segment (row438.fastSlot terminal438) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part438_60 : Segment (row438.fastSlot terminal438) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay438 : row438.run terminal438 = true :=
  row438.run_of_fast_segment (by decide) terminal438 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part438_0 part438_4) (combine part438_8 part438_12)) (combine (combine part438_16 part438_20) (combine part438_24 part438_28))) (combine (combine (combine part438_32 part438_36) (combine part438_40 part438_44)) (combine (combine part438_48 part438_52) (combine part438_56 part438_60))))

end Levine.RankThreeLowCharts
