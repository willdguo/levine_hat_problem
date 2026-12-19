import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data06

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal86 (_ : Nat) (_ : List Nat) := false

theorem tags86 : row86.agrees = true := by kernel_check_true

private theorem part86_0 : Segment (row86.fastSlot terminal86) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part86_4 : Segment (row86.fastSlot terminal86) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part86_8 : Segment (row86.fastSlot terminal86) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part86_12 : Segment (row86.fastSlot terminal86) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part86_16 : Segment (row86.fastSlot terminal86) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part86_20 : Segment (row86.fastSlot terminal86) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part86_24 : Segment (row86.fastSlot terminal86) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part86_28 : Segment (row86.fastSlot terminal86) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part86_32 : Segment (row86.fastSlot terminal86) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part86_36 : Segment (row86.fastSlot terminal86) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part86_40 : Segment (row86.fastSlot terminal86) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part86_44 : Segment (row86.fastSlot terminal86) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part86_48 : Segment (row86.fastSlot terminal86) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part86_52 : Segment (row86.fastSlot terminal86) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part86_56 : Segment (row86.fastSlot terminal86) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part86_60 : Segment (row86.fastSlot terminal86) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay86 : row86.run terminal86 = true :=
  row86.run_of_fast_segment (by decide) terminal86 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part86_0 part86_4) (combine part86_8 part86_12)) (combine (combine part86_16 part86_20) (combine part86_24 part86_28))) (combine (combine (combine part86_32 part86_36) (combine part86_40 part86_44)) (combine (combine part86_48 part86_52) (combine part86_56 part86_60))))

end Levine.RankThreeLowCharts
