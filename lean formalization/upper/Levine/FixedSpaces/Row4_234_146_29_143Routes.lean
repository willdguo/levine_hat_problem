import Levine.FixedSpaces.Chart4_234Index
import Levine.FixedSpaces.Row4_234_146_29_143Valid

namespace Levine.FixedSpaces.Row4_234_146_29_143
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 32768
set_option Elab.async false

open GraphCutSpan.Kernel ChartWalshPrice.Adaptive.Pivot

private def routes : Array Route := #[
  ⟨0, [0, 2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], 0x5346201⟩,
  ⟨1, [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], 0x3546201⟩,
  ⟨2, [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], 0x46573012⟩,
  ⟨3, [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], 0x3546201⟩,
  ⟨4, [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], 0x3546201⟩,
  ⟨5, [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], 0x3546201⟩,
  ⟨6, [], 0x3564201⟩,
  ⟨7, [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], 0x3546201⟩,
  ⟨8, [3, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3, 0, 1, 3], 0x5364201⟩,
  ⟨9, [], 0x3564201⟩,
  ⟨10, [], 0x3564201⟩,
  ⟨11, [], 0x46753012⟩,
  ⟨12, [], 0x3564201⟩,
  ⟨13, [], 0x3564201⟩,
  ⟨14, [3, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3, 0, 1, 3], 0x5364201⟩,
  ⟨15, [], 0x3564201⟩,
  ⟨16, [], 0x46753012⟩,
  ⟨17, [], 0x3564201⟩,
  ⟨18, [], 0x3564201⟩,
  ⟨19, [], 0x3564201⟩,
  ⟨20, [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], 0x3546201⟩,
  ⟨21, [], 0x3564201⟩,
  ⟨22, [0, 2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], 0x5346201⟩,
  ⟨23, [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], 0x3546201⟩,
  ⟨24, [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], 0x3546201⟩,
  ⟨25, [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], 0x46573012⟩,
  ⟨26, [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], 0x3546201⟩,
  ⟨27, [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], 0x3546201⟩]

private def route (i : Nat) := routes[i]?.getD default

private def check := test rows route Chart4_234.select

private theorem block0 : Segment check 0 16 :=
  @segment _ 0 16 (by kernel_check_true)

private theorem block16 : Segment check 16 28 :=
  @segment _ 16 12 (by kernel_check_true)

theorem safe : Spaces.Safe 4 234 (GraphCutSpan.Fixed.gate target) :=
  FixedSpaces.safe (by decide) table tags valid leaf run rows locate exact_row
    route Chart4_234.select (combine block0 block16)

end Levine.FixedSpaces.Row4_234_146_29_143
