import Levine.ChartWalshData.SignedPivot4_1Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_1

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open LocalDoubleCut.Polar.Batch

theorem packet23_ok : packet23.valid 4 1 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger1.rates packet23 = true)

def block23 : Section.Block 4 1 := ⟨ledger1, packet23, ⟨packet23_ok⟩⟩

def extendPacket24 := widen 8 7 0

end Levine.ChartWalshPrice.SignedPivot4_1
