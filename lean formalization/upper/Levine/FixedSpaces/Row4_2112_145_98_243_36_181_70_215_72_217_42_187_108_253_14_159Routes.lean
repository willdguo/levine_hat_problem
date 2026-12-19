import Levine.FixedSpaces.Chart4_2112Index
import Levine.FixedSpaces.Row4_2112_145_98_243_36_181_70_215_72_217_42_187_108_253_14_159Valid

namespace Levine.FixedSpaces.Row4_2112_145_98_243_36_181_70_215_72_217_42_187_108_253_14_159
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 32768
set_option Elab.async false

open GraphCutSpan.Kernel ChartWalshPrice.Adaptive.Pivot

private def routes : Array Route := #[
  ⟨0, [], 0x34120⟩]

private def route (i : Nat) := routes[i]?.getD default

private def check := test rows route Chart4_2112.select

private theorem block0 : Segment check 0 1 :=
  @segment _ 0 1 (by kernel_check_true)

theorem safe : Spaces.Safe 4 2112 (GraphCutSpan.Fixed.gate target) :=
  FixedSpaces.safe (by decide) table tags valid leaf run rows locate exact_row
    route Chart4_2112.select block0

end Levine.FixedSpaces.Row4_2112_145_98_243_36_181_70_215_72_217_42_187_108_253_14_159
