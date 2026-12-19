import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data21

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal361 (_ : Nat) (_ : List Nat) := false

theorem tags361 : row361.agrees = true := by kernel_check_true

private theorem part361_0 : Segment (row361.fastSlot terminal361) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part361_4 : Segment (row361.fastSlot terminal361) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part361_8 : Segment (row361.fastSlot terminal361) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part361_12 : Segment (row361.fastSlot terminal361) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part361_16 : Segment (row361.fastSlot terminal361) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part361_20 : Segment (row361.fastSlot terminal361) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part361_24 : Segment (row361.fastSlot terminal361) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part361_28 : Segment (row361.fastSlot terminal361) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part361_32 : Segment (row361.fastSlot terminal361) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part361_36 : Segment (row361.fastSlot terminal361) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part361_40 : Segment (row361.fastSlot terminal361) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part361_44 : Segment (row361.fastSlot terminal361) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part361_48 : Segment (row361.fastSlot terminal361) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part361_52 : Segment (row361.fastSlot terminal361) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part361_56 : Segment (row361.fastSlot terminal361) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part361_60 : Segment (row361.fastSlot terminal361) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay361 : row361.run terminal361 = true :=
  row361.run_of_fast_segment (by decide) terminal361 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part361_0 part361_4) (combine part361_8 part361_12)) (combine (combine part361_16 part361_20) (combine part361_24 part361_28))) (combine (combine (combine part361_32 part361_36) (combine part361_40 part361_44)) (combine (combine part361_48 part361_52) (combine part361_56 part361_60))))

end Levine.RankThreeLowCharts
