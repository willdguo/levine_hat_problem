import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data02
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal34 (_ : Nat) (s : List Nat) := index34.lookupStars (RankThreeLowData.stars 34) s

theorem tags34 : row34.agrees = true := by kernel_check_true

private theorem part34_0 : Segment (row34.fastSlot terminal34) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part34_4 : Segment (row34.fastSlot terminal34) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part34_8 : Segment (row34.fastSlot terminal34) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part34_12 : Segment (row34.fastSlot terminal34) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part34_16 : Segment (row34.fastSlot terminal34) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part34_20 : Segment (row34.fastSlot terminal34) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part34_24 : Segment (row34.fastSlot terminal34) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part34_28 : Segment (row34.fastSlot terminal34) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part34_32 : Segment (row34.fastSlot terminal34) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part34_36 : Segment (row34.fastSlot terminal34) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part34_40 : Segment (row34.fastSlot terminal34) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part34_44 : Segment (row34.fastSlot terminal34) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part34_48 : Segment (row34.fastSlot terminal34) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part34_52 : Segment (row34.fastSlot terminal34) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part34_56 : Segment (row34.fastSlot terminal34) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part34_60 : Segment (row34.fastSlot terminal34) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay34 : row34.run terminal34 = true :=
  row34.run_of_fast_segment (by decide) terminal34 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part34_0 part34_4) (combine part34_8 part34_12)) (combine (combine part34_16 part34_20) (combine part34_24 part34_28))) (combine (combine (combine part34_32 part34_36) (combine part34_40 part34_44)) (combine (combine part34_48 part34_52) (combine part34_56 part34_60))))

end Levine.RankThreeLowCharts
