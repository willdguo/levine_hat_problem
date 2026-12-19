import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data06
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal96 (_ : Nat) (s : List Nat) := index96.lookupStars (RankThreeLowData.stars 96) s

theorem tags96 : row96.agrees = true := by kernel_check_true

private theorem part96_0 : Segment (row96.fastSlot terminal96) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part96_4 : Segment (row96.fastSlot terminal96) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part96_8 : Segment (row96.fastSlot terminal96) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part96_12 : Segment (row96.fastSlot terminal96) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part96_16 : Segment (row96.fastSlot terminal96) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part96_20 : Segment (row96.fastSlot terminal96) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part96_24 : Segment (row96.fastSlot terminal96) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part96_28 : Segment (row96.fastSlot terminal96) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part96_32 : Segment (row96.fastSlot terminal96) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part96_36 : Segment (row96.fastSlot terminal96) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part96_40 : Segment (row96.fastSlot terminal96) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part96_44 : Segment (row96.fastSlot terminal96) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part96_48 : Segment (row96.fastSlot terminal96) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part96_52 : Segment (row96.fastSlot terminal96) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part96_56 : Segment (row96.fastSlot terminal96) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part96_60 : Segment (row96.fastSlot terminal96) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay96 : row96.run terminal96 = true :=
  row96.run_of_fast_segment (by decide) terminal96 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part96_0 part96_4) (combine part96_8 part96_12)) (combine (combine part96_16 part96_20) (combine part96_24 part96_28))) (combine (combine (combine part96_32 part96_36) (combine part96_40 part96_44)) (combine (combine part96_48 part96_52) (combine part96_56 part96_60))))

end Levine.RankThreeLowCharts
