import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data01

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal19 (_ : Nat) (_ : List Nat) := false

theorem tags19 : row19.agrees = true := by kernel_check_true

private theorem part19_0 : Segment (row19.fastSlot terminal19) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part19_4 : Segment (row19.fastSlot terminal19) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part19_8 : Segment (row19.fastSlot terminal19) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part19_12 : Segment (row19.fastSlot terminal19) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part19_16 : Segment (row19.fastSlot terminal19) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part19_20 : Segment (row19.fastSlot terminal19) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part19_24 : Segment (row19.fastSlot terminal19) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part19_28 : Segment (row19.fastSlot terminal19) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part19_32 : Segment (row19.fastSlot terminal19) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part19_36 : Segment (row19.fastSlot terminal19) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part19_40 : Segment (row19.fastSlot terminal19) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part19_44 : Segment (row19.fastSlot terminal19) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part19_48 : Segment (row19.fastSlot terminal19) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part19_52 : Segment (row19.fastSlot terminal19) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part19_56 : Segment (row19.fastSlot terminal19) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part19_60 : Segment (row19.fastSlot terminal19) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay19 : row19.run terminal19 = true :=
  row19.run_of_fast_segment (by decide) terminal19 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part19_0 part19_4) (combine part19_8 part19_12)) (combine (combine part19_16 part19_20) (combine part19_24 part19_28))) (combine (combine (combine part19_32 part19_36) (combine part19_40 part19_44)) (combine (combine part19_48 part19_52) (combine part19_56 part19_60))))

end Levine.RankThreeLowCharts
