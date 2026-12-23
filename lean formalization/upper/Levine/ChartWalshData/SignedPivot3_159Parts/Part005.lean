import Levine.ChartWalshData.SignedPivot3_159Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 7 1 [0x50005, 0x180019], 5, ![
    ⟨extendPacket1 0x5a005a, extendPacket1 0x1d821d82⟩,
    ⟨extendPacket1 0x5d0055, extendPacket1 0x56c92949⟩,
    ⟨extendPacket1 0x180018, extendPacket1 0x7f847f84⟩,
    ⟨extendPacket1 0x200020, extendPacket1 0x1500150⟩,
    ⟨extendPacket1 0x400040, extendPacket1 0x4600460⟩], [
    ⟨16, [
      ⟨extendPacket1 0x7000f, extendPacket1 0x30003, extendPacket1 0x4b3480⟩,
      ⟨extendPacket1 0x1f0018, extendPacket1 0x70004, extendPacket1 0x4b3480⟩], [
      ⟨0, 1, extendPacket1 0x39435b4⟩,
      ⟨0, 2, extendPacket1 0x28215b1⟩,
      ⟨1, 2, extendPacket1 0x1e92112⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_159


namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 159 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 159 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_159


namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 159 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_159


namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_159
