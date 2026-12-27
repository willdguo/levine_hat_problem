import Levine.FixedSpaces.Batch6_65Part00
import Levine.FixedSpaces.Batch6_65Part01
import Levine.FixedSpaces.Batch6_65Part02
import Levine.FixedSpaces.Batch6_65Part03
import Levine.FixedSpaces.Batch6_65Part04
import Levine.FixedSpaces.Batch6_65Part05
import Levine.FixedSpaces.Batch6_65Part06
import Levine.FixedSpaces.Batch6_65Part07
import Levine.FixedSpaces.Batch6_65Part08
import Levine.FixedSpaces.Batch6_65Part09
import Levine.FixedSpaces.Batch6_65Part10
import Levine.FixedSpaces.Batch6_65Part11
import Levine.FixedSpaces.Batch6_65Part12
import Levine.FixedSpaces.Batch6_65Part13
import Levine.FixedSpaces.Batch6_65Part14
import Levine.FixedSpaces.Batch6_65Part15

namespace Levine.ChartWalshPrice.Batch6_65
open Adaptive SpaceCensus
open LocalDoubleCut.Polar.Batch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private noncomputable def half0 := Pivot.Spaces.alternate Part00.blockGate Part08.blockGate

private theorem half0_ok : Pivot.Spaces.Safe 6 65 half0 :=
  Pivot.Spaces.Safe.alternate Part00.blockGate_ok Part08.blockGate_ok

private noncomputable def half1 := Pivot.Spaces.alternate Part01.blockGate Part09.blockGate

private theorem half1_ok : Pivot.Spaces.Safe 6 65 half1 :=
  Pivot.Spaces.Safe.alternate Part01.blockGate_ok Part09.blockGate_ok

private noncomputable def half2 := Pivot.Spaces.alternate Part02.blockGate Part10.blockGate

private theorem half2_ok : Pivot.Spaces.Safe 6 65 half2 :=
  Pivot.Spaces.Safe.alternate Part02.blockGate_ok Part10.blockGate_ok

private noncomputable def half3 := Pivot.Spaces.alternate Part03.blockGate Part11.blockGate

private theorem half3_ok : Pivot.Spaces.Safe 6 65 half3 :=
  Pivot.Spaces.Safe.alternate Part03.blockGate_ok Part11.blockGate_ok

private noncomputable def half4 := Pivot.Spaces.alternate Part04.blockGate Part12.blockGate

private theorem half4_ok : Pivot.Spaces.Safe 6 65 half4 :=
  Pivot.Spaces.Safe.alternate Part04.blockGate_ok Part12.blockGate_ok

private noncomputable def half5 := Pivot.Spaces.alternate Part05.blockGate Part13.blockGate

private theorem half5_ok : Pivot.Spaces.Safe 6 65 half5 :=
  Pivot.Spaces.Safe.alternate Part05.blockGate_ok Part13.blockGate_ok

private noncomputable def half6 := Pivot.Spaces.alternate Part06.blockGate Part14.blockGate

private theorem half6_ok : Pivot.Spaces.Safe 6 65 half6 :=
  Pivot.Spaces.Safe.alternate Part06.blockGate_ok Part14.blockGate_ok

private noncomputable def half7 := Pivot.Spaces.alternate Part07.blockGate Part15.blockGate

private theorem half7_ok : Pivot.Spaces.Safe 6 65 half7 :=
  Pivot.Spaces.Safe.alternate Part07.blockGate_ok Part15.blockGate_ok

private noncomputable def half8 := Pivot.Spaces.alternate half0 half4

private theorem half8_ok : Pivot.Spaces.Safe 6 65 half8 :=
  Pivot.Spaces.Safe.alternate half0_ok half4_ok

private noncomputable def half9 := Pivot.Spaces.alternate half1 half5

private theorem half9_ok : Pivot.Spaces.Safe 6 65 half9 :=
  Pivot.Spaces.Safe.alternate half1_ok half5_ok

private noncomputable def half10 := Pivot.Spaces.alternate half2 half6

private theorem half10_ok : Pivot.Spaces.Safe 6 65 half10 :=
  Pivot.Spaces.Safe.alternate half2_ok half6_ok

private noncomputable def half11 := Pivot.Spaces.alternate half3 half7

private theorem half11_ok : Pivot.Spaces.Safe 6 65 half11 :=
  Pivot.Spaces.Safe.alternate half3_ok half7_ok

private noncomputable def half12 := Pivot.Spaces.alternate half8 half10

private theorem half12_ok : Pivot.Spaces.Safe 6 65 half12 :=
  Pivot.Spaces.Safe.alternate half8_ok half10_ok

private noncomputable def half13 := Pivot.Spaces.alternate half9 half11

private theorem half13_ok : Pivot.Spaces.Safe 6 65 half13 :=
  Pivot.Spaces.Safe.alternate half9_ok half11_ok

noncomputable def blockGate := Pivot.Spaces.alternate half12 half13

theorem blockGate_ok : Pivot.Spaces.Safe 6 65 blockGate :=
  Pivot.Spaces.Safe.alternate half12_ok half13_ok

end Levine.ChartWalshPrice.Batch6_65
