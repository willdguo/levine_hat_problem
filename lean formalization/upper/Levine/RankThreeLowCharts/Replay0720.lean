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

def terminal720 (_ : Nat) (s : List Nat) := index720.lookupStars (RankThreeLowData.stars 720) s

theorem tags720 : row720.agrees = true := by kernel_check_true

private theorem part720_0 : Segment (row720.fastSlot terminal720) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part720_4 : Segment (row720.fastSlot terminal720) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part720_8 : Segment (row720.fastSlot terminal720) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part720_12 : Segment (row720.fastSlot terminal720) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part720_16 : Segment (row720.fastSlot terminal720) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part720_20 : Segment (row720.fastSlot terminal720) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part720_24 : Segment (row720.fastSlot terminal720) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part720_28 : Segment (row720.fastSlot terminal720) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part720_32 : Segment (row720.fastSlot terminal720) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part720_36 : Segment (row720.fastSlot terminal720) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part720_40 : Segment (row720.fastSlot terminal720) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part720_44 : Segment (row720.fastSlot terminal720) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part720_48 : Segment (row720.fastSlot terminal720) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part720_52 : Segment (row720.fastSlot terminal720) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part720_56 : Segment (row720.fastSlot terminal720) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part720_60 : Segment (row720.fastSlot terminal720) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay720 : row720.run terminal720 = true :=
  row720.run_of_fast_segment (by decide) terminal720 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part720_0 part720_4) (combine part720_8 part720_12)) (combine (combine part720_16 part720_20) (combine part720_24 part720_28))) (combine (combine (combine part720_32 part720_36) (combine part720_40 part720_44)) (combine (combine part720_48 part720_52) (combine part720_56 part720_60))))

end Levine.RankThreeLowCharts
