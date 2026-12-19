import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data36

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal644 (_ : Nat) (_ : List Nat) := false

theorem tags644 : row644.agrees = true := by kernel_check_true

private theorem part644_0 : Segment (row644.fastSlot terminal644) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part644_4 : Segment (row644.fastSlot terminal644) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part644_8 : Segment (row644.fastSlot terminal644) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part644_12 : Segment (row644.fastSlot terminal644) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part644_16 : Segment (row644.fastSlot terminal644) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part644_20 : Segment (row644.fastSlot terminal644) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part644_24 : Segment (row644.fastSlot terminal644) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part644_28 : Segment (row644.fastSlot terminal644) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part644_32 : Segment (row644.fastSlot terminal644) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part644_36 : Segment (row644.fastSlot terminal644) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part644_40 : Segment (row644.fastSlot terminal644) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part644_44 : Segment (row644.fastSlot terminal644) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part644_48 : Segment (row644.fastSlot terminal644) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part644_52 : Segment (row644.fastSlot terminal644) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part644_56 : Segment (row644.fastSlot terminal644) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part644_60 : Segment (row644.fastSlot terminal644) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay644 : row644.run terminal644 = true :=
  row644.run_of_fast_segment (by decide) terminal644 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part644_0 part644_4) (combine part644_8 part644_12)) (combine (combine part644_16 part644_20) (combine part644_24 part644_28))) (combine (combine (combine part644_32 part644_36) (combine part644_40 part644_44)) (combine (combine part644_48 part644_52) (combine part644_56 part644_60))))

end Levine.RankThreeLowCharts
