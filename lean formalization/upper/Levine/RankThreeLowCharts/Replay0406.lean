import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data24
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal406 (_ : Nat) (s : List Nat) := index406.lookupStars (RankThreeLowData.stars 406) s

theorem tags406 : row406.agrees = true := by kernel_check_true

private theorem part406_0 : Segment (row406.fastSlot terminal406) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part406_4 : Segment (row406.fastSlot terminal406) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part406_8 : Segment (row406.fastSlot terminal406) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part406_12 : Segment (row406.fastSlot terminal406) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part406_16 : Segment (row406.fastSlot terminal406) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part406_20 : Segment (row406.fastSlot terminal406) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part406_24 : Segment (row406.fastSlot terminal406) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part406_28 : Segment (row406.fastSlot terminal406) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part406_32 : Segment (row406.fastSlot terminal406) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part406_36 : Segment (row406.fastSlot terminal406) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part406_40 : Segment (row406.fastSlot terminal406) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part406_44 : Segment (row406.fastSlot terminal406) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part406_48 : Segment (row406.fastSlot terminal406) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part406_52 : Segment (row406.fastSlot terminal406) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part406_56 : Segment (row406.fastSlot terminal406) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part406_60 : Segment (row406.fastSlot terminal406) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay406 : row406.run terminal406 = true :=
  row406.run_of_fast_segment (by decide) terminal406 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part406_0 part406_4) (combine part406_8 part406_12)) (combine (combine part406_16 part406_20) (combine part406_24 part406_28))) (combine (combine (combine part406_32 part406_36) (combine part406_40 part406_44)) (combine (combine part406_48 part406_52) (combine part406_56 part406_60))))

end Levine.RankThreeLowCharts
